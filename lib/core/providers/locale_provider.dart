import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  static String languageKey = 'languageCode';

  Locale locale = const Locale('en');

  String languageCode = 'en';

  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();

    languageCode = prefs.getString(languageKey) ?? 'en';

    locale = Locale(languageCode);

    notifyListeners();
  }

  Future<void> changeLocale(String value) async {
    languageCode = value;

    locale = Locale(value);

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(languageKey, value);

    notifyListeners();
  }
}
