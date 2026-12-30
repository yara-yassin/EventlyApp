import 'package:evently_app/core/networking/cache_helper.dart';
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  static const String themeKey = 'isDarkMode';

  bool isDarkMode = false;

  ThemeMode themeMode = ThemeMode.light;

  Future<void> loadTheme() async {
    // final prefs = await SharedPreferences.getInstance();

    isDarkMode = await CacheHelper.getData(key: themeKey) ?? false;

    themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  Future<void> toggleTheme(bool value) async {
    isDarkMode = value;

    themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;

    // final prefs = await SharedPreferences.getInstance();
    await CacheHelper.saveData(key: themeKey, value: value);

    notifyListeners();
  }
}
