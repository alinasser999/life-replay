import 'package:shared_preferences/shared_preferences.dart';
import '../models/memory.dart';

class OnboardingState {
  static const _keyCompleted = 'onboarding_completed';
  static const _keyNotifyPref = 'notification_pref';
  static const _keySelectedAlbums = 'selected_albums';

  static Future<bool> isCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyCompleted) ?? false;
  }

  static Future<void> markComplete({
    required NotificationPref notifyPref,
    required List<String> albumIds,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyCompleted, true);
    await prefs.setString(_keyNotifyPref, notifyPref.name);
    await prefs.setStringList(_keySelectedAlbums, albumIds);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyCompleted);
    await prefs.remove(_keyNotifyPref);
    await prefs.remove(_keySelectedAlbums);
  }
}
