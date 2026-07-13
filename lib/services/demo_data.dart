import '../models/memory.dart';
import 'media_service.dart';

class DemoData {
  static final List<Memory> memories = [
    Memory(
      id: 'demo-1', title: 'Sunset at the Beach',
      caption: 'Golden hour with the family. The kids built their first sandcastle.',
      year: '2025', date: DateTime(2025, 7, 4),
      imageUrl: null, isFavorite: true,
      locationName: 'Santa Monica Beach',
      tags: ['beach', 'sunset', 'family'],
      people: ['Alice', 'Ben'],
    ),
    Memory(
      id: 'demo-4', title: 'Birthday Surprise',
      caption: 'Emma turned 30! Surprise party at The Rooftop.',
      year: '2025', date: DateTime(2025, 5, 20),
      imageUrl: null, isFavorite: true,
      locationName: 'The Rooftop Lounge',
      tags: ['birthday', 'celebration', 'friends'],
      people: ['Emma', 'James', 'Sarah'],
    ),
    Memory(
      id: 'demo-2', title: 'Hiking in the Mountains',
      caption: 'Early morning trail run. Caught the fog lifting over the ridge.',
      year: '2025', date: DateTime(2025, 3, 12),
      imageUrl: null, isFavorite: false,
      locationName: 'Mount Rainier',
      tags: ['hiking', 'nature', 'adventure'],
      people: ['Alex'],
    ),
    Memory(
      id: 'demo-3', title: 'Sunday Brunch',
      caption: 'Pancakes, coffee, and good conversation.',
      year: '2024', date: DateTime(2024, 11, 18),
      imageUrl: null, isFavorite: false,
      tags: ['food', 'weekend'],
      people: ['Sarah', 'Mike'],
    ),
    Memory(
      id: 'demo-5', title: 'Christmas Eve Dinner',
      caption: 'Traditional feast with the whole family gathered around.',
      year: '2024', date: DateTime(2024, 12, 24),
      imageUrl: null, isFavorite: true,
      tags: ['holiday', 'family', 'food'],
      people: ['Alice', 'Ben', 'Emma', 'James'],
    ),
    Memory(
      id: 'demo-6', title: 'Tokyo Street Photography',
      caption: 'Wandering through Shibuya at midnight. The neon signs were incredible.',
      year: '2024', date: DateTime(2024, 9, 8),
      imageUrl: null, isFavorite: false,
      locationName: 'Shibuya, Tokyo',
      tags: ['travel', 'photography', 'city'],
      people: [],
    ),
    Memory(
      id: 'demo-7', title: 'Wedding Anniversary',
      caption: 'Five years. Same person, deeper love.',
      year: '2025', date: DateTime(2025, 6, 15),
      imageUrl: null, isFavorite: true,
      locationName: 'Turtle Bay Resort',
      tags: ['anniversary', 'love', 'celebration'],
      people: ['Alex'],
    ),
    Memory(
      id: 'demo-8', title: 'First Snow of Winter',
      caption: 'Woke up to a white blanket covering everything.',
      year: '2025', date: DateTime(2025, 1, 5),
      imageUrl: null, isFavorite: false,
      locationName: 'Home',
      tags: ['nature', 'seasons'],
      people: [],
    ),
  ];

  static final List<Person> people = [
    Person(id: 'p-1', name: 'Emma', avatarUrl: null, memoryCount: 2, relationship: 'partner'),
    Person(id: 'p-2', name: 'Alex', avatarUrl: null, memoryCount: 2, relationship: 'partner'),
    Person(id: 'p-3', name: 'Sarah', avatarUrl: null, memoryCount: 2, relationship: 'friend'),
    Person(id: 'p-4', name: 'Ben', avatarUrl: null, memoryCount: 2, relationship: 'family'),
    Person(id: 'p-5', name: 'James', avatarUrl: null, memoryCount: 2, relationship: 'friend'),
    Person(id: 'p-6', name: 'Mike', avatarUrl: null, memoryCount: 1, relationship: 'friend'),
    Person(id: 'p-7', name: 'Alice', avatarUrl: null, memoryCount: 2, relationship: 'family'),
  ];

  static final List<Trip> trips = [
    Trip(id: 't-1', title: 'Tokyo Adventure', description: 'Two weeks exploring Japan', startDate: DateTime(2024, 9, 1), endDate: DateTime(2024, 9, 15), photoCount: 3),
    Trip(id: 't-2', title: 'Summer Road Trip', description: 'West coast drive from LA to Seattle', startDate: DateTime(2025, 7, 1), endDate: DateTime(2025, 7, 10), photoCount: 5),
  ];

  static final List<Replay> replays = [
    Replay(id: 'r-1', title: 'Summer Vibes', replayType: 'story', description: 'A look back at our sunniest days', thumbnailPath: null, durationMs: 30000, mood: 'happy'),
    Replay(id: 'r-2', title: '2024 in Review', replayType: 'yearly', description: 'Your year wrapped in moments', thumbnailPath: null, durationMs: 60000, mood: 'nostalgic'),
    Replay(id: 'r-3', title: 'Tokyo Memories', replayType: 'trip', description: 'Relive the Japan trip', thumbnailPath: null, durationMs: 45000, mood: 'adventurous'),
  ];

  static Memory? get dailyMemory => memories.firstWhere((m) => m.isFavorite, orElse: () => memories.first);
}
