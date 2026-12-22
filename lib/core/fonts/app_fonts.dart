import 'package:evently_app/core/colors/app_dark_colors.dart';
import 'package:evently_app/core/colors/app_light_colors.dart';
import 'package:evently_app/core/fonts/font_weights.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EvenlyAppFonts {
  // Font Size 24 - SemiBold
  static TextStyle font24W600MainLight = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyLightAppColors.mainColor,
  );

  static TextStyle font24W600MainDark = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyLightAppColors.mainColor,
  );

  // Font Size 20 - SemiBold
  static TextStyle font20W600MainTextLight = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyLightAppColors.mainTextColor,
  );

  static TextStyle font20W600MainTextDark = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyDarkAppColors.mainTextColor,
  );

  static TextStyle font20W600InputDark = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyDarkAppColors.inputColor,
  );

  // Font Size 16 - Regular
  static TextStyle font16W400SecTextLight = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeightHelper.regular,
    color: EventlyLightAppColors.secondaryTextColor,
  );

  static TextStyle font16W400SecTextDark = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeightHelper.regular,
    color: EventlyDarkAppColors.secondaryTextColor,
  );

  // Font Size 14 - SemiBold
  static TextStyle font14W600InputLight = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyLightAppColors.inputColor,
  );

  static TextStyle font14W600InputDark = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyDarkAppColors.inputColor,
  );

  static TextStyle font14W600MainLight = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyLightAppColors.mainColor,
  );

  static TextStyle font14W600MainDark = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: EventlyDarkAppColors.mainColor,
  );

  // Font Size 18 - Medium
  static TextStyle font18W500MainLight = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeightHelper.medium,
    color: EventlyLightAppColors.mainColor,
  );

  static TextStyle font18W500MainDark = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeightHelper.medium,
    color: EventlyDarkAppColors.mainColor,
  );

  static TextStyle font18W500InputLight = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeightHelper.medium,
    color: EventlyLightAppColors.inputColor,
  );

  static TextStyle font18W500InputDark = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeightHelper.medium,
    color: EventlyDarkAppColors.inputColor,
  );

  static TextStyle font18W500MainTextLight = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeightHelper.medium,
    color: EventlyLightAppColors.mainTextColor,
  );

  static TextStyle font18W500MainTextDark = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeightHelper.medium,
    color: EventlyDarkAppColors.mainTextColor,
  );

  // Font Size 14 - Medium
  static TextStyle font14W500SecLight = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: EventlyLightAppColors.secondaryTextColor,
  );
  static TextStyle font14W500SecDark = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: EventlyDarkAppColors.secondaryTextColor,
  );
}
