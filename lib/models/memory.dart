class Memory {
  final String id;
  final String title;
  final String caption;
  final String year;
  final String? imageUrl;
  final String? thumbnailUrl;
  final List<String> people;
  final DateTime date;
  final String type;
  final bool isFavorite;
  final String? locationName;
  final String? city;
  final String? country;
  final double? latitude;
  final double? longitude;
  final List<String> tags;

  const Memory({
    required this.id,
    required this.title,
    this.caption = '',
    required this.year,
    this.imageUrl,
    this.thumbnailUrl,
    this.people = const [],
    required this.date,
    this.type = 'photo',
    this.isFavorite = false,
    this.locationName,
    this.city,
    this.country,
    this.latitude,
    this.longitude,
    this.tags = const [],
  });
}

class Person {
  final String id;
  final String name;
  final String? avatarUrl;
  final int memoryCount;
  final String relationship;
  final bool isFavorite;

  const Person({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.memoryCount = 0,
    this.relationship = 'friend',
    this.isFavorite = false,
  });
}

enum NotificationPref { daily, weekly, none }

class OnboardingData {
  final bool photoAccess;
  final List<String> selectedAlbums;
  final NotificationPref notificationPref;
  final bool completed;

  const OnboardingData({
    this.photoAccess = false,
    this.selectedAlbums = const [],
    this.notificationPref = NotificationPref.daily,
    this.completed = false,
  });

  OnboardingData copyWith({
    bool? photoAccess,
    List<String>? selectedAlbums,
    NotificationPref? notificationPref,
    bool? completed,
  }) {
    return OnboardingData(
      photoAccess: photoAccess ?? this.photoAccess,
      selectedAlbums: selectedAlbums ?? this.selectedAlbums,
      notificationPref: notificationPref ?? this.notificationPref,
      completed: completed ?? this.completed,
    );
  }
}

class Album {
  final String id;
  final String name;
  final int count;
  final bool selected;

  const Album({
    required this.id,
    required this.name,
    this.count = 0,
    this.selected = false,
  });

  Album copyWith({bool? selected}) => Album(
    id: id,
    name: name,
    count: count,
    selected: selected ?? this.selected,
  );
}
