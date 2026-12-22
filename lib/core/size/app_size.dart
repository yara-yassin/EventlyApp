import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension AppConfig on BuildContext {
  //width 440
  double get width => MediaQuery.of(this).size.width;

  //height 956
  double get height => MediaQuery.of(this).size.height;

  //theme Config
  ThemeData get appTheme => Theme.of(this);
  TextTheme get textTheme => appTheme.textTheme;
  ColorScheme get colorScheme => appTheme.colorScheme;

  //localization Config
  AppLocalizations get localization => AppLocalizations.of(this)!;
}
