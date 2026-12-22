import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/size/app_size.dart';
import '../../../l10n/app_localizations.dart';
import '../widgets/language_item.dart';
import '../widgets/profile_option_card.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback? onLogout;
  final VoidCallback? onAddEvent;

  const ProfileScreen({super.key, this.onLogout, this.onAddEvent});

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;
    final localizations = context.localization;

    final isDarkMode = context.watch<ThemeProvider>().isDarkMode;
    final localeProvider = context.watch<LocaleProvider>();

    return Column(
      children: [
        // Profile Image
        Container(
          width: 104,
          height: 104,
          decoration: BoxDecoration(
            color: colors.primary,
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: Icon(Icons.person, color: colors.onPrimary, size: 50),
          ),
        ),

        const SizedBox(height: 18),

        // Name
        Text(
          'John Safwat',
          style: textTheme.titleLarge?.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        // Email
        Text(
          'johnsafwat.route@gmail.com',
          style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),

        const SizedBox(height: 32),

        // Dark Mode
        ProfileOptionCard(
          title: localizations.darkMode,
          trailing: Switch.adaptive(
            value: isDarkMode,
            activeThumbColor: colors.onPrimary,
            activeTrackColor: colors.primary,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: const Color(0xFFE9E9EB),
            onChanged: (value) {
              context.read<ThemeProvider>().toggleTheme(value);
            },
          ),
        ),

        const SizedBox(height: 16),

        // Language
        ProfileOptionCard(
          title: localizations.language,
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: colors.primary,
            size: 22,
          ),
          onTap: () {
            showLanguageDialog(
              context,
              localizations,
              localeProvider.locale.languageCode,
            );
          },
        ),

        const SizedBox(height: 16),

        // Logout
        ProfileOptionCard(
          title: localizations.logout,
          trailing: Icon(Icons.logout, color: colors.error, size: 24),
          onTap: () {
            showLogoutDialog(context, localizations);
          },
        ),
      ],
    );
  }

  // Language Dialog
  void showLanguageDialog(
    BuildContext context,
    AppLocalizations localizations,
    String currentLanguage,
  ) {
    final provider = context.read<LocaleProvider>();
    final colors = context.colorScheme;
    final textTheme = context.textTheme;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text(
            localizations.chooseLanguage,
            style: textTheme.titleLarge?.copyWith(color: colors.onSurface),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LanguageItem(
                title: localizations.english,
                isSelected: currentLanguage == 'en',
                onTap: () {
                  provider.changeLocale('en');
                  Navigator.pop(dialogContext);
                },
              ),
              LanguageItem(
                title: localizations.arabic,
                isSelected: currentLanguage == 'ar',
                onTap: () {
                  provider.changeLocale('ar');
                  Navigator.pop(dialogContext);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Logout Dialog
  void showLogoutDialog(BuildContext context, AppLocalizations localizations) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text(
            localizations.logout,
            style: textTheme.titleLarge?.copyWith(color: colors.onSurface),
          ),
          content: Text(
            localizations.logoutConfirmation,
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(
                localizations.cancel,
                style: TextStyle(color: colors.primary),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                onLogout?.call();
              },
              child: Text(
                localizations.confirm,
                style: TextStyle(color: colors.error),
              ),
            ),
          ],
        );
      },
    );
  }
}
