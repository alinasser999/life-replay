import 'package:supabase_flutter/supabase_flutter.dart';
import 'ml_service.dart';

final _seasons = ['winter', 'winter', 'spring', 'spring', 'spring', 'summer', 'summer', 'summer', 'fall', 'fall', 'fall', 'winter'];

const _palettes = <String, List<String>>{
  'sunrise': ['#FF9A56', '#FFD7A0', '#B8D4E3'],
  'sunset': ['#E8655A', '#E8A84C', '#4A6FA5'],
  'landscape': ['#5B8FB9', '#8CB369', '#F4E285'],
  'beach': ['#7EC8E3', '#F4D58D', '#E8D5B7'],
  'cityscape': ['#707070', '#B0B0B0', '#D8D8D8'],
  'nature': ['#4A7C59', '#7CB342', '#C5E1A5'],
  'food': ['#E8655A', '#F4A261', '#E8C4A0'],
  'portrait': ['#F4A261', '#E76F51', '#264653'],
  'selfie': ['#F4A261', '#E76F51', '#264653'],
  'pet': ['#8D6E63', '#A1887F', '#D7CCC8'],
  'event': ['#E8655A', '#E8A84C', '#F4D58D'],
  'night': ['#1A1A2E', '#16213E', '#0F3460'],
  'indoor': ['#D4A574', '#C9A87C', '#B8A08A'],
  'casual': ['#8CB369', '#F4E285', '#5B8FB9'],
};

const _emotions = <String, String>{
  'sunrise': 'hopeful', 'sunset': 'serene', 'portrait': 'happy',
  'selfie': 'content', 'food': 'satisfied', 'landscape': 'peaceful',
  'cityscape': 'energetic', 'nature': 'calm', 'beach': 'joyful',
  'pet': 'joyful', 'indoor': 'cozy', 'event': 'celebratory',
  'night': 'reflective', 'casual': 'neutral',
};

const _captions = <String, List<String>>{
  'sunrise': ['Starting the day with a beautiful sunrise.', 'Early morning light at its finest.'],
  'sunset': ['Chasing another golden sunset.', 'The sky puts on a show tonight.'],
  'food': ['A delicious moment worth capturing.', 'Good food, good mood.'],
  'landscape': ['Taking in the view.', 'Nature never disappoints.'],
  'beach': ['Beach vibes and salty air.', 'Ocean therapy.'],
  'cityscape': ['Urban exploration.', 'City lights and big dreams.'],
  'nature': ['Finding peace in nature.', 'Green therapy for the soul.'],
  'pet': ['Cutest companion ever.', 'Unconditional love in one frame.'],
  'portrait': ['A moment captured.', 'Someone special in the frame.'],
  'selfie': ['Just another day.', 'Living in the moment.'],
  'event': ["Celebrating life's beautiful moments.", 'Making memories with the ones we love.'],
  'night': ['When the city comes alive at night.', 'Stars and city lights.'],
  'indoor': ['Cozy vibes indoors.', 'Home is where the heart is.'],
  'casual': ['A moment in time.', 'Life in the everyday.'],
};

class AnalysisService {
  final SupabaseClient _client;

  AnalysisService(this._client);

  Future<void> analyzeMedia(String mediaId, {MlAnalysisResult? mlResult}) async {
    try {
      final media = await _client.from('media').select('*').eq('id', mediaId).single();

      await _client.from('media').update({
        'processing_status': 'processing',
        'last_processed_at': DateTime.now().toIso8601String(),
      }).eq('id', mediaId);

      await _runAnalysis(media, mlResult);

      await _client.from('media').update({
        'processing_status': 'completed',
      }).eq('id', mediaId);
    } catch (e) {
      await _client.from('media').update({
        'processing_status': 'failed',
      }).eq('id', mediaId);
    }
  }

  Future<void> _runAnalysis(Map<String, dynamic> media, MlAnalysisResult? mlResult) async {
    final takenAt = media['taken_at'] != null ? DateTime.parse(media['taken_at']) : DateTime.now();
    final hour = takenAt.hour;
    final month = takenAt.month;

    final timeOfDay = hour < 5 ? 'night' : hour < 8 ? 'dawn' : hour < 12 ? 'morning' : hour < 13 ? 'noon' : hour < 17 ? 'afternoon' : hour < 20 ? 'evening' : 'night';
    final season = _seasons[month - 1];

    final w = (media['width'] as num?)?.toDouble() ?? 0;
    final h = (media['height'] as num?)?.toDouble() ?? 0;
    final filename = (media['original_filename'] as String? ?? '').toLowerCase();
    final fileSize = (media['file_size'] as num?)?.toDouble() ?? 0;
    final hasGPS = media['latitude'] != null && media['longitude'] != null;
    final isPortrait = w > 0 && h > 0 && w / h < 1;
    final isLandscape = w > 0 && h > 0 && w / h > 1.2;
    final isLowRes = w * h < 100000 && w * h > 0;
    final isHighRes = w * h > 2000000;
    final mlTags = mlResult?.labels ?? [];
    final mlFaces = mlResult?.faceCount ?? 0;

    String scene;
    if (mlTags.isNotEmpty) {
      final lowerTags = mlTags.map((t) => t.toLowerCase()).toList();
      if (lowerTags.any((t) => ['food', 'meal', 'dish', 'cuisine'].contains(t))) scene = 'food';
      else if (lowerTags.any((t) => ['pet', 'dog', 'cat', 'animal'].contains(t))) scene = 'pet';
      else if (lowerTags.any((t) => ['plant', 'flower', 'tree', 'garden'].contains(t))) scene = 'nature';
      else if (lowerTags.any((t) => ['architecture', 'building', 'house'].contains(t))) scene = 'cityscape';
      else if (lowerTags.any((t) => ['water', 'ocean', 'sea', 'beach', 'river'].contains(t))) scene = 'landscape';
      else if (lowerTags.any((t) => ['mountain', 'hill', 'valley'].contains(t))) scene = 'landscape';
      else if (lowerTags.any((t) => ['car', 'vehicle'].contains(t))) scene = 'transport';
      else scene = 'casual';
    } else {
      if (filename.contains('selfie') || filename.contains('portrait') || (isPortrait && !hasGPS)) scene = 'selfie';
      else if (filename.contains('food') || filename.contains('dinner') || filename.contains('lunch') || filename.contains('breakfast')) scene = 'food';
      else if (filename.contains('sunset') || filename.contains('sunrise')) scene = 'sunset';
      else if (filename.contains('beach') || filename.contains('ocean') || filename.contains('sea') || filename.contains('coast')) scene = 'beach';
      else if (filename.contains('city') || filename.contains('street') || filename.contains('building') || filename.contains('urban')) scene = 'cityscape';
      else if (filename.contains('party') || filename.contains('birthday') || filename.contains('wedding') || filename.contains('celebration')) scene = 'event';
      else if (filename.contains('pet') || filename.contains('dog') || filename.contains('cat') || filename.contains('puppy')) scene = 'pet';
      else if (filename.contains('mountain') || filename.contains('forest') || filename.contains('nature') || filename.contains('hike')) scene = 'landscape';
      else if (isLandscape) scene = 'landscape';
      else if (isPortrait) scene = 'portrait';
      else scene = 'casual';
    }

    final qualityScore = w > 0 && h > 0 ? ((w * h) / (4000 * 3000)).clamp(0.1, 1.0) : 0.5;
    final fileQuality = fileSize > 0 ? (fileSize / (w * h * 3.0)).clamp(0.1, 1.0) : 0.5;
    final aestheticScore = ((qualityScore + fileQuality) / 2 + 0.15).clamp(0.1, 1.0);
    final isBlurry = isLowRes && fileSize / (w * h) < 0.5;

    final tags = <String>{timeOfDay, season, scene};
    if (mlTags.isNotEmpty) tags.addAll(mlTags.map((t) => t.toLowerCase()));
    if (mlFaces > 0) tags.add('people');
    if (hasGPS) tags.add('location-tagged');
    if (isHighRes) tags.add('high-resolution');
    if (filename.contains('birthday')) tags.add('birthday');
    if (filename.contains('vacation') || filename.contains('travel') || filename.contains('trip')) tags.add('travel');
    if (filename.contains('family')) tags.add('family');
    if (filename.contains('friends')) tags.add('friends');
    if (filename.contains('wedding')) tags.add('wedding');

    final captionOptions = _captions[scene] ?? ['A moment in time.'];
    final caption = mlResult?.caption ?? captionOptions[DateTime.now().millisecondsSinceEpoch % captionOptions.length];
    final emotion = _emotions[scene] ?? 'neutral';
    final colors = _palettes[scene] ?? _palettes['casual']!;

    final description = 'A $timeOfDay $season $scene photo.';
    final captionFinal = mlResult?.caption ?? caption;

    final objectsDetected = mlTags.take(10).toList();
    final moodTags = _moodFor(scene);
    final allTags = {...tags, ...moodTags}.where((t) => t.isNotEmpty).toList();

    await _client.from('media_analysis').upsert({
      'media_id': media['id'],
      'user_id': media['user_id'],
      'scene_type': scene,
      'scene_subtype': null,
      'aesthetic_score': aestheticScore,
      'quality_score': qualityScore,
      'emotion': emotion,
      'time_of_day': timeOfDay,
      'season': season,
      'objects_detected': objectsDetected,
      'colors': colors,
      'is_blurry': isBlurry,
      'people_count': mlFaces,
      'description': description,
      'caption': captionFinal,
      'tags': allTags,
      'analyzed_at': DateTime.now().toIso8601String(),
      'model_version': 'lifereplay-flutter-v2',
    });
  }

  Set<String> _moodFor(String scene) {
    return {
      'sunrise': 'hopeful', 'sunset': 'serene', 'portrait': 'happy',
      'selfie': 'content', 'food': 'satisfied', 'landscape': 'peaceful',
      'cityscape': 'energetic', 'nature': 'calm', 'beach': 'joyful',
      'pet': 'joyful', 'indoor': 'cozy', 'event': 'celebratory',
      'night': 'reflective', 'casual': 'neutral',
    }.entries.where((e) => e.key == scene).map((e) => e.value).toSet();
  }
}
