import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefUtils {
  static Future<void> saveString(String key, String value, SharedPreferences prefs) async {
    await prefs.setString(key, value);
  }

  static String? getString(String key, SharedPreferences prefs) {
    return prefs.getString(key);
  }

  static Future<void> remove(String key, SharedPreferences prefs) async {
    await prefs.remove(key);
  }
}
