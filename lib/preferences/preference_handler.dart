// lib/preferences/preference_handler.dart
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceHandler {
  static const String _isLogin = "isLogin";
  static const String _userId = "userId";     // pake 'userId'
  static const String _userName = "userName"; // pake 'userName' (camelCase)

  static Future<void> saveLogin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLogin, value);
  }

  static Future<bool?> getLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLogin);
  }

  static Future<void> removeLogin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLogin);
    await prefs.remove(_userName);
    await prefs.remove(_userId);
  }

  static Future<void> saveUserData(String id, String usn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userId, id);
    await prefs.setString(_userName, usn);
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userName);
  }

  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userId);
  }

  // debug helper
  static Future<void> debugPrintAll() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    print('🔑 SharedPreferences keys: $keys');
    for (var k in keys) print(' - $k = ${prefs.get(k)}');
  }
}
