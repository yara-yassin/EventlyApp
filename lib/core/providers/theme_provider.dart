import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String themeKey = 'isDarkMode';

  bool isDarkMode = false;

  ThemeMode themeMode = ThemeMode.light;

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    isDarkMode = prefs.getBool(themeKey) ?? false;

    themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  Future<void> toggleTheme(bool value) async {
    isDarkMode = value;

    themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(themeKey, value);

    notifyListeners();
  }
}
