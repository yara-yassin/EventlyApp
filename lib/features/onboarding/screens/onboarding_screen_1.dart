import 'package:evently_app/core/colors/app_light_colors.dart';
import 'package:evently_app/core/images/app_images.dart';
import 'package:evently_app/core/size/app_size.dart';
import 'package:evently_app/features/onboarding/widgets/option_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/theme_provider.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/shared_widgets/custom_elevated_button/custom_elevated_button.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = context.colorScheme;
    final textTheme = context.textTheme;

    final localizations = context.localization;

    final width = context.width;
    final height = context.height;

    final themeProvider = context.watch<ThemeProvider>();
    final isLightSelected = !themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: EventlyLightAppColors.transparentColor,
        foregroundColor: colors.onSurface,

        title: Image.asset(
          isLightSelected
              ? EvenlyAppImages.logoLight
              : EvenlyAppImages.logoDark,
          width: width * 0.32,
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.043,
            vertical: height * 0.012,
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Onboarding Image
              Center(
                child: SvgPicture.asset(
                  isLightSelected
                      ? EvenlyAppImages.onBoarding1Light
                      : EvenlyAppImages.onBoarding1Dark,
                  width: width * 0.86,
                  height: height * 0.39,
                  fit: BoxFit.contain,
                ),
              ),

              // Title
              Text(
                localizations.personalizeYourExperience,
                style: textTheme.titleLarge,
              ),

              // Description
              Text(
                localizations.choosePreferredThemeAndLanguage,
                style: textTheme.bodyMedium,
              ),

              // Language Selection
              OptionRow(isLanguage: true),

              // Theme Selection
              OptionRow(isLanguage: false),

              // Let's Start Button
              CustomElevatedButton(
                height: height,
                colorTheme: colors,
                textTheme: textTheme,
                text: localizations.letsStart,
                onButtonPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    EvenlyAppRoutes.introductionScreenRouteName,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
