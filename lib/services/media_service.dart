import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/memory.dart';

class MediaService {
  final SupabaseClient _client;

  MediaService(this._client);

  Future<List<Memory>> getMemories({
    int page = 1,
    int perPage = 50,
    String? year,
    bool? favorites,
    String? search,
  }) async {
    var query = _client
        .from('media')
        .select('*, media_analysis(*)')
        .eq('is_deleted', false);

    if (year != null) {
      final start = DateTime(int.parse(year), 1, 1);
      final end = DateTime(int.parse(year) + 1, 1, 1);
      query = query.gte('taken_at', start.toIso8601String());
      query = query.lte('taken_at', end.toIso8601String());
    }

    if (favorites == true) {
      query = query.eq('is_favorite', true);
    }

    if (search != null && search.isNotEmpty) {
      query = query.textSearch('description', search);
    }

    final data = await query
        .order('taken_at', ascending: false)
        .range((page - 1) * perPage, (page * perPage) - 1);

    return _parseMemories(data);
  }

  Future<Memory?> getMemory(String id) async {
    final data = await _client
        .from('media')
        .select('*, media_analysis(*)')
        .eq('id', id)
        .maybeSingle();
    if (data == null) return null;
    return _parseMemory(data);
  }

  Future<Memory> createMemory(Map<String, dynamic> fields) async {
    final id = const Uuid().v4();
    fields['id'] = id;
    await _client.from('media').insert(fields);
    return (await getMemory(id))!;
  }

  Future<void> toggleFavorite(String id, bool isFavorite) async {
    await _client.from('media').update({'is_favorite': isFavorite}).eq('id', id);
  }

  Future<void> deleteMemory(String id) async {
    await _client.from('media').update({
      'is_deleted': true,
      'deleted_at': DateTime.now().toIso8601String(),
    }).eq('id', id);
  }

  Future<List<Event>> getEvents({int page = 1, int perPage = 20}) async {
    final data = await _client
        .from('events')
        .select('*')
        .order('start_date', ascending: false)
        .range((page - 1) * perPage, (page * perPage) - 1);
    return data.map((e) => Event(
      id: e['id'],
      title: e['title'] ?? '',
      eventType: e['event_type'] ?? '',
      description: e['description'],
      startDate: DateTime.parse(e['start_date']),
      endDate: DateTime.parse(e['end_date']),
      locationName: e['location_name'],
      photoCount: e['photo_count'] ?? 0,
      importance: e['importance'],
    )).toList();
  }

  Future<List<Person>> getPeople() async {
    final data = await _client
        .from('people')
        .select('*')
        .order('photo_count', ascending: false);
    return data.map((p) => Person(
      id: p['id'],
      name: p['name'] ?? 'Unknown',
      avatarUrl: p['cover_photo_id'],
      memoryCount: p['photo_count'] ?? 0,
      relationship: p['relationship'] ?? 'friend',
    )).toList();
  }

  Future<List<Trip>> getTrips() async {
    final data = await _client
        .from('trips')
        .select('*')
        .order('start_date', ascending: false);
    return data.map((t) => Trip(
      id: t['id'],
      title: t['title'] ?? 'Untitled Trip',
      description: t['description'],
      startDate: t['start_date'] != null ? DateTime.parse(t['start_date']) : null,
      endDate: t['end_date'] != null ? DateTime.parse(t['end_date']) : null,
      photoCount: t['photo_count'] ?? 0,
    )).toList();
  }

  Future<List<Replay>> getReplays({bool? featured}) async {
    var query = _client
        .from('replays')
        .select('*');
    if (featured == true) {
      query = query.eq('is_featured', true);
    }
    final data = await query.order('generated_at', ascending: false);
    return data.map((r) => Replay(
      id: r['id'],
      title: r['title'],
      replayType: r['replay_type'],
      description: r['description'],
      thumbnailPath: r['thumbnail_path'],
      durationMs: r['duration_ms'],
      mood: r['mood'],
    )).toList();
  }

  Future<Memory?> getDailyMemory() async {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final data = await _client
        .from('daily_memories')
        .select('*, media(*, media_analysis(*))')
        .eq('memory_date', today)
        .maybeSingle();
    if (data == null) return null;
    final media = data['media'];
    if (media == null) return null;
    return _parseMemory(media);
  }

  Future<List<Memory>> findSimilarMemories(String mediaId, {int limit = 12}) async {
    final data = await _client.rpc('find_similar_memories', params: {
      'p_media_id': mediaId,
      'p_user_id': _client.auth.currentUser!.id,
      'p_limit': limit,
    });
    if (data == null) return [];
    return (data as List).map((m) => Memory(
      id: m['id'],
      title: m['title'] ?? 'Untitled',
      caption: m['caption'] ?? '',
      year: m['year'] ?? 'Recent',
      imageUrl: _resolveImageUrl(m['thumbnail_path'] as String?, m['image_url'] as String?),
      date: DateTime.now(),
      tags: [],
    )).toList();
  }

  List<Memory> _parseMemories(List<dynamic> data) {
    return data.map((m) => _parseMemory(m)).toList();
  }

  Memory _parseMemory(dynamic m) {
    final analysis = m['media_analysis'];
    final storagePath = m['storage_path'] as String?;
    final thumbnailPath = m['thumbnail_path'] as String?;
    return Memory(
      id: m['id'],
      title: analysis is Map ? (analysis['caption'] ?? m['original_filename'] ?? 'Untitled') : (m['original_filename'] ?? 'Untitled'),
      caption: analysis is Map ? (analysis['description'] ?? '') : '',
      year: _formatYear(m['taken_at']),
      imageUrl: _resolveImageUrl(thumbnailPath, storagePath),
      date: m['taken_at'] != null ? DateTime.parse(m['taken_at']) : DateTime.now(),
      type: m['media_type'] ?? 'photo',
      isFavorite: m['is_favorite'] ?? false,
      locationName: m['location_name'],
      city: m['city'],
      country: m['country'],
      latitude: m['latitude'],
      longitude: m['longitude'],
      tags: analysis is Map ? ((analysis['tags'] as List<dynamic>?)?.cast<String>() ?? []) : [],
    );
  }

  String _resolveImageUrl(String? thumbnailPath, String? storagePath) {
    final path = thumbnailPath ?? storagePath;
    if (path == null) return '';
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    try {
      final bucket = thumbnailPath != null ? 'thumbnails' : 'originals';
      return _client.storage.from(bucket).getPublicUrl(path);
    } catch (_) {
      return path;
    }
  }

  String _formatYear(dynamic takenAt) {
    if (takenAt == null) return 'Recent';
    final date = DateTime.parse(takenAt);
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays < 7) return 'This Week';
    if (diff.inDays < 30) return 'This Month';
    if (diff.inDays < 60) return 'Last Month';
    if (diff.inDays < 365) return '${diff.inDays ~/ 30} Months Ago';
    final years = now.year - date.year;
    return '$years ${years == 1 ? 'Year' : 'Years'} Ago';
  }
}

class Event {
  final String id;
  final String title;
  final String eventType;
  final String? description;
  final DateTime startDate;
  final DateTime endDate;
  final String? locationName;
  final int photoCount;
  final int? importance;
  Event({required this.id, required this.title, required this.eventType, this.description, required this.startDate, required this.endDate, this.locationName, this.photoCount = 0, this.importance});
}

class Trip {
  final String id;
  final String title;
  final String? description;
  final DateTime? startDate;
  final DateTime? endDate;
  final int photoCount;
  Trip({required this.id, required this.title, this.description, this.startDate, this.endDate, this.photoCount = 0});
}

class Replay {
  final String id;
  final String title;
  final String replayType;
  final String? description;
  final String? thumbnailPath;
  final int? durationMs;
  final String? mood;
  Replay({required this.id, required this.title, required this.replayType, this.description, this.thumbnailPath, this.durationMs, this.mood});
}
