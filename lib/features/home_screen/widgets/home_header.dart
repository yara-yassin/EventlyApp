import 'package:evently_app/core/providers/user_provider.dart';
import 'package:evently_app/core/size/app_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;
    final localizations = context.localization;
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    var isDark = themeProvider.isDarkMode;
    final userProvider = context.watch<UserProvider>();
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                localizations.welcomeBack,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                userProvider.currentUser!.name!,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.onSurface,
                ),
              ),
            ],
          ),
        ),

        IconButton(
          onPressed: () {
            themeProvider.toggleTheme(!isDark);
          },
          icon: Icon(
            isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            color: colors.primary,
            size: 25,
          ),
        ),

        GestureDetector(
          onTap: () {
            localeProvider.changeLocale(
              localeProvider.languageCode == 'en' ? 'ar' : 'en',
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              localeProvider.languageCode.toUpperCase(),
              style: TextStyle(
                color: colors.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
