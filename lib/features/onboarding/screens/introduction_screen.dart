import 'package:evently_app/core/images/app_images.dart';
import 'package:evently_app/core/providers/on_boarding_provider.dart';
import 'package:evently_app/core/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:evently_app/core/size/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/shared_widgets/custom_elevated_button/custom_elevated_button.dart';

class IntroductionScreen extends StatefulWidget {
  const IntroductionScreen({super.key});

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  late final PageController pageController;

  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      onFinished();
    }
  }

  void skipPages() {
    onFinished();
  }

  void onFinished() async {
    await OnBoardingProvider.markSeen();
    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      EvenlyAppRoutes.loginScreenRouteName,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final localizations = context.localization;

    final isDark = theme.brightness == Brightness.dark;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    final width = context.width;
    final height = context.height;

    final images = [
      isDark
          ? EvenlyAppImages.onBoarding2Dark
          : EvenlyAppImages.onBoarding2Light,
      isDark
          ? EvenlyAppImages.onBoarding3Dark
          : EvenlyAppImages.onBoarding3Light,
      isDark
          ? EvenlyAppImages.onBoarding4Dark
          : EvenlyAppImages.onBoarding4Light,
    ];

    final titles = [
      localizations.introductionTitle1,
      localizations.introductionTitle2,
      localizations.introductionTitle3,
    ];

    final descriptions = [
      localizations.introductionDescription1,
      localizations.introductionDescription2,
      localizations.introductionDescription3,
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: buildCustomAppBar(
        hasSkip: true,
        onSkipPressed: skipPages,
        context: context,
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.043,
            vertical: height * 0.012,
          ),

          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: 3,

                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },

                  itemBuilder: (context, index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        // Illustration
                        Expanded(
                          flex: 6,
                          child: Center(
                            child: SvgPicture.asset(
                              images[index],
                              width: double.infinity,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        SizedBox(height: height * 0.022),

                        // Page Indicators
                        Directionality(
                          textDirection: isEnglish
                              ? TextDirection.ltr
                              : TextDirection.rtl,

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: List.generate(3, (index) {
                              final isSelected = currentPage == index;

                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeInOut,

                                margin: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),

                                width: isSelected ? 21 : 8,
                                height: 8,

                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? colorScheme.primary
                                      : colorScheme.outline,

                                  borderRadius: BorderRadius.circular(20),
                                ),
                              );
                            }),
                          ),
                        ),

                        SizedBox(height: height * 0.022),

                        // Title
                        Text(
                          titles[index],
                          textAlign: TextAlign.start,
                          style: textTheme.titleLarge?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),

                        SizedBox(height: height * 0.012),

                        // Description
                        Expanded(
                          flex: 4,
                          child: SingleChildScrollView(
                            child: Text(
                              descriptions[index],
                              textAlign: TextAlign.start,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Next Button
              CustomElevatedButton(
                height: height,
                colorTheme: colorScheme,
                textTheme: textTheme,

                text: currentPage == 2
                    ? localizations.getStarted
                    : localizations.next,

                onButtonPressed: nextPage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
