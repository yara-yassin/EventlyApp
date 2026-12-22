import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/size/app_size.dart';
import '../../../l10n/app_localizations.dart';
import 'build_tab_button_widget.dart';
import 'build_them_button_widget.dart';

class OptionRow extends StatelessWidget {
  const OptionRow({super.key, required this.isLanguage});

  final bool isLanguage;

  @override
  Widget build(BuildContext context) {
    final width = context.width;

    final localizations = AppLocalizations.of(context)!;

    final localeProvider = context.watch<LocaleProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final isEnglishSelected = localeProvider.locale.languageCode == 'en';

    final isDarkMode = themeProvider.isDarkMode;

    final textStyle = textTheme.titleMedium?.copyWith(
      color: colorScheme.primary,
    );

    if (isLanguage) {
      return Row(
        children: [
          Text(localizations.language, style: textStyle),

          const Spacer(),

          buildTabButton(
            context: context,
            title: localizations.english,
            width: width * 0.22,
            isSelected: isEnglishSelected,
            onTap: () {
              localeProvider.changeLocale('en');
            },
          ),

          SizedBox(width: width * 0.02),

          buildTabButton(
            context: context,
            title: localizations.arabic,
            width: width * 0.20,
            isSelected: !isEnglishSelected,
            onTap: () {
              localeProvider.changeLocale('ar');
            },
          ),
        ],
      );
    }

    return Row(
      children: [
        Text(localizations.theme, style: textStyle),

        const Spacer(),

        buildThemeButton(
          context: context,
          icon: Icons.wb_sunny_rounded,
          isSelected: !isDarkMode,
          onTap: () {
            themeProvider.toggleTheme(false);
          },
        ),

        SizedBox(width: width * 0.02),

        buildThemeButton(
          context: context,
          icon: Icons.dark_mode,
          isSelected: isDarkMode,
          onTap: () {
            themeProvider.toggleTheme(true);
          },
        ),
      ],
    );
  }
}
