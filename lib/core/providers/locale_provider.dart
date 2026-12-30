import 'package:flutter/material.dart';

import '../networking/cache_helper.dart';

class LocaleProvider extends ChangeNotifier {
  static String languageKey = 'languageCode';

  Locale locale = const Locale('en');

  String languageCode = 'en';

  Future<void> loadLocale() async {
    // final prefs = await SharedPreferences.getInstance();

    languageCode = await CacheHelper.getData(key: languageKey) ?? 'en';

    locale = Locale(languageCode);

    notifyListeners();
  }

  Future<void> changeLocale(String value) async {
    languageCode = value;

    locale = Locale(value);

    // final prefs = await SharedPreferences.getInstance();

    await CacheHelper.saveData(key: languageKey, value: value);

    notifyListeners();
  }
}
