import 'package:flutter/material.dart';

import '../colors/app_dark_colors.dart';
import '../colors/app_light_colors.dart';
import '../fonts/app_fonts.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: EventlyLightAppColors.backgroundColor,
    colorScheme: const ColorScheme.light(
      // Primary
      primary: EventlyLightAppColors.mainColor,
      onPrimary: EventlyLightAppColors.whiteColor,
      primaryContainer: EventlyLightAppColors.mainColor,

      // Error
      error: EventlyLightAppColors.redColor,

      // Surface
      surface: EventlyLightAppColors.inputColor,
      onSurface: EventlyLightAppColors.mainTextColor,
      onSurfaceVariant: EventlyLightAppColors.secondaryTextColor,

      surfaceContainerHighest: EventlyLightAppColors.backgroundColor,
      // Outline
      outline: EventlyLightAppColors.disableColor,
      outlineVariant: EventlyLightAppColors.strokeColor,
    ),
    iconTheme: const IconThemeData(color: EventlyLightAppColors.mainColor),

    textTheme: TextTheme(
      headlineMedium: EvenlyAppFonts.font24W600MainLight,
      titleLarge: EvenlyAppFonts.font20W600MainTextLight,
      titleMedium: EvenlyAppFonts.font18W500MainTextLight,
      titleSmall: EvenlyAppFonts.font14W600MainLight,

      bodyLarge: EvenlyAppFonts.font18W500MainTextLight,
      bodyMedium: EvenlyAppFonts.font16W400SecTextLight,
      bodySmall: EvenlyAppFonts.font14W600MainLight,

      labelLarge: EvenlyAppFonts.font14W600MainLight,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: EventlyLightAppColors.backgroundColor,
      foregroundColor: EventlyLightAppColors.mainTextColor,
      elevation: 0,
      centerTitle: true,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: EventlyLightAppColors.inputColor,

      hintStyle: EvenlyAppFonts.font16W400SecTextLight,

      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: EventlyLightAppColors.strokeColor),
        borderRadius: BorderRadius.circular(12),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: EventlyLightAppColors.mainColor),
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    scaffoldBackgroundColor: EventlyDarkAppColors.backgroundColor,

    colorScheme: const ColorScheme.dark(
      // Primary
      primary: EventlyDarkAppColors.mainColor,
      onPrimary: EventlyDarkAppColors.whiteColor,
      primaryContainer: EventlyDarkAppColors.whiteColor,
      // Error
      error: EventlyDarkAppColors.redColor,

      // Surface
      surface: EventlyDarkAppColors.inputColor,
      onSurface: EventlyDarkAppColors.mainTextColor,
      onSurfaceVariant: EventlyDarkAppColors.secondaryTextColor,

      // Outline
      outline: EventlyDarkAppColors.disableColor,
      outlineVariant: EventlyDarkAppColors.strokeColor,

      surfaceContainerHighest: EventlyDarkAppColors.backgroundColor,
    ),

    iconTheme: const IconThemeData(color: EventlyDarkAppColors.mainColor),

    textTheme: TextTheme(
      titleLarge: EvenlyAppFonts.font20W600MainTextDark,
      titleMedium: EvenlyAppFonts.font18W500MainTextDark,
      titleSmall: EvenlyAppFonts.font14W600MainDark,

      bodyLarge: EvenlyAppFonts.font18W500MainTextDark,
      bodyMedium: EvenlyAppFonts.font16W400SecTextDark,
      bodySmall: EvenlyAppFonts.font14W600MainDark,

      labelLarge: EvenlyAppFonts.font14W600MainDark,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: EventlyDarkAppColors.backgroundColor,
      foregroundColor: EventlyDarkAppColors.mainTextColor,
      elevation: 0,
      centerTitle: true,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: EventlyDarkAppColors.inputColor,

      hintStyle: EvenlyAppFonts.font16W400SecTextDark,

      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: EventlyDarkAppColors.strokeColor),
        borderRadius: BorderRadius.circular(12),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: EventlyDarkAppColors.mainColor),
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
