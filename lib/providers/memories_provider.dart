import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/memory.dart';
import '../services/media_service.dart';
import '../services/supabase_service.dart';
import '../services/analysis_service.dart';
import '../services/demo_data.dart';

class MemoriesProvider extends ChangeNotifier {
  late final MediaService _mediaService;
  late final AnalysisService _analysisService;
  List<Memory> _memories = [];
  List<Memory> _featured = [];
  List<Person> _people = [];
  List<Trip> _trips = [];
  List<Replay> _replays = [];
  Memory? _dailyMemory;
  bool _isLoading = false;
  bool _isUploading = false;
  String? _error;
  int _currentPage = 1;
  bool _hasMore = true;

  MemoriesProvider() {
    final client = SupabaseService.instance.client;
    _mediaService = MediaService(client);
    _analysisService = AnalysisService(client);
  }

  List<Memory> get memories => _memories;
  List<Memory> get featured => _featured;
  List<Person> get people => _people;
  List<Trip> get trips => _trips;
  List<Replay> get replays => _replays;
  Memory? get dailyMemory => _dailyMemory;
  bool get isLoading => _isLoading || _isUploading;
  bool get isUploading => _isUploading;
  String? get error => _error;
  bool get hasMore => _hasMore;

  Future<void> loadInitialData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.wait([
        _loadMemories(),
        _loadFeatured(),
        _loadPeople(),
        _loadDailyMemory(),
        _loadReplays(),
        _loadTrips(),
      ]);
      _saveToCache();
    } catch (e) {
      _error = 'Could not load your memories. Check your connection.';
      _loadFromCache();
    }

    if (_memories.isEmpty && _people.isEmpty) {
      _seedDemo();
    }

    _isLoading = false;
    notifyListeners();
  }

  void _seedDemo() {
    _memories = List.from(DemoData.memories);
    _people = List.from(DemoData.people);
    _trips = List.from(DemoData.trips);
    _replays = List.from(DemoData.replays);
    _dailyMemory = DemoData.dailyMemory;
    _error = null;
    _hasMore = false;
  }

  Future<void> _loadMemories({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
    }
    final results = await _mediaService.getMemories(page: _currentPage);
    if (refresh) {
      _memories = results;
    } else {
      _memories.addAll(results);
    }
    _hasMore = results.length >= 50;
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoading) return;
    _currentPage++;
    await _loadMemories();
    notifyListeners();
  }

  Future<void> refresh() async {
    _error = null;
    try {
      await _loadMemories(refresh: true);
    } catch (e) {
      _error = 'Could not refresh.';
    }
    notifyListeners();
  }

  Future<void> searchMemories(String query) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final results = await _mediaService.getMemories(search: query);
      _memories = results;
    } catch (e) {
      _error = 'Search failed. Please try again.';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> filterByFavorites() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    final results = _memories.where((m) => m.isFavorite).toList();
    _memories = results.isNotEmpty ? results : _memories;
    _error = results.isEmpty ? null : _error;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> filterByType(String type) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    final results = _memories.where((m) => m.type == type).toList();
    _memories = results.isNotEmpty ? results : _memories;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> filterByYear(String year) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final results = await _mediaService.getMemories(year: year);
      _memories = results;
    } catch (e) {
      _error = 'Filter failed.';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _loadFeatured() async {
    _featured = await _mediaService.getMemories(favorites: true);
  }

  Future<void> _loadPeople() async {
    _people = await _mediaService.getPeople();
  }

  Future<void> _loadDailyMemory() async {
    _dailyMemory = await _mediaService.getDailyMemory();
  }

  Future<void> _loadReplays() async {
    _replays = await _mediaService.getReplays(featured: true);
  }

  Future<void> _loadTrips() async {
    _trips = await _mediaService.getTrips();
  }

  Future<void> createMemory(Uint8List bytes, String fileName) async {
    _isUploading = true;
    _error = null;
    notifyListeners();
    try {
      final client = SupabaseService.instance.client;
      final userId = client.auth.currentUser!.id;
      final storagePath = '${userId}/${DateTime.now().millisecondsSinceEpoch}_$fileName';

      await client.storage.from('originals').uploadBinary(
        storagePath,
        bytes,
        fileOptions: FileOptions(contentType: 'image/jpeg', upsert: false),
      );

      final signedUrl = await client.storage.from('originals').createSignedUrl(storagePath, 60 * 60 * 24 * 365);

      final id = const Uuid().v4();
      final memory = Memory(
        id: id,
        title: fileName,
        caption: '',
        year: 'Just Now',
        imageUrl: signedUrl,
        thumbnailUrl: signedUrl,
        date: DateTime.now(),
        type: 'photo',
      );

      _memories.insert(0, memory);
      _saveToCache();

      try {
        await _mediaService.createMemory({
          'id': id,
          'storage_path': storagePath,
          'user_id': userId,
          'media_type': 'photo',
          'original_filename': fileName,
          'file_size': bytes.length,
          'taken_at': DateTime.now().toIso8601String(),
        });
      } catch (_) {}

      try {
        await _analysisService.analyzeMedia(id);
      } catch (_) {}

      _isUploading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Could not save memory. Please try again.';
      _isUploading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(String id, bool isFavorite) async {
    try {
      await _mediaService.toggleFavorite(id, isFavorite);
      final idx = _memories.indexWhere((m) => m.id == id);
      if (idx != -1) {
        final old = _memories[idx];
        _memories[idx] = Memory(
          id: old.id, title: old.title, caption: old.caption,
          year: old.year, imageUrl: old.imageUrl,
          thumbnailUrl: old.thumbnailUrl,
          people: old.people, date: old.date, type: old.type,
          isFavorite: isFavorite,
          locationName: old.locationName, city: old.city,
          country: old.country, latitude: old.latitude,
          longitude: old.longitude, tags: old.tags,
        );
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<List<Memory>> findSimilar(String id) async {
    try {
      return await _mediaService.findSimilarMemories(id);
    } catch (_) {
      return [];
    }
  }

  Future<void> deleteMemory(String id) async {
    try {
      await _mediaService.deleteMemory(id);
      _memories.removeWhere((m) => m.id == id);
      notifyListeners();
    } catch (_) {}
  }

  Future<void> _saveToCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = _memories.map((m) => {
        'id': m.id, 'title': m.title, 'caption': m.caption,
        'year': m.year, 'imageUrl': m.imageUrl, 'thumbnailUrl': m.thumbnailUrl,
        'date': m.date.toIso8601String(), 'type': m.type,
        'isFavorite': m.isFavorite, 'locationName': m.locationName,
        'city': m.city, 'country': m.country,
        'tags': m.tags, 'people': m.people,
      }).toList();
      await prefs.setString('cached_memories', jsonEncode(data));
    } catch (_) {}
  }

  void _loadFromCache() {
    try {
      SharedPreferences.getInstance().then((prefs) {
        final raw = prefs.getString('cached_memories');
        if (raw == null) return;
        final list = jsonDecode(raw) as List;
        _memories = list.map((m) => Memory(
          id: m['id'], title: m['title'] ?? '',
          caption: m['caption'] ?? '', year: m['year'] ?? 'Recent',
          imageUrl: m['imageUrl'], thumbnailUrl: m['thumbnailUrl'],
          date: DateTime.parse(m['date']),
          type: m['type'] ?? 'photo',
          isFavorite: m['isFavorite'] ?? false,
          locationName: m['locationName'], city: m['city'],
          country: m['country'],
          tags: (m['tags'] as List?)?.cast<String>() ?? [],
          people: (m['people'] as List?)?.cast<String>() ?? [],
        )).toList();
        _error = null;
        notifyListeners();
      });
    } catch (_) {}
  }
}
