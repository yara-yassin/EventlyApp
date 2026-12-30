// import 'package:shared_preferences/shared_preferences.dart';
//
// class CacheHelper {
//   static SharedPreferences? sharedPreferences;
//
//   static Future<void> init() async {
//     sharedPreferences = await SharedPreferences.getInstance();
//   }
//
//   static Future<bool> saveData({
//     required String key,
//     required dynamic value,
//   }) async {
//     if (value is String) {
//       return await sharedPreferences!.setString(key, value);
//     }
//     if (value is int) {
//       return await sharedPreferences!.setInt(key, value);
//     }
//     if (value is bool) {
//       return await sharedPreferences!.setBool(key, value);
//     }
//     return await sharedPreferences!.setDouble(key, value);
//   }
//
//   static dynamic getData({required String key}) {
//     return sharedPreferences!.get(key);
//   }
//
//   static Future<bool> removeData({required String key}) async {
//     return await sharedPreferences!.remove(key);
//   }
// }

import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static dynamic getData({required String key}) {
    return _prefs?.get(key);
  }

  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    if (value is bool) return prefs.setBool(key, value);
    if (value is String) return prefs.setString(key, value);
    if (value is int) return prefs.setInt(key, value);
    if (value is double) return prefs.setDouble(key, value);
    return false;
  }

  static Future<bool> removeData({required String key}) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    return prefs.remove(key);
  }
}
