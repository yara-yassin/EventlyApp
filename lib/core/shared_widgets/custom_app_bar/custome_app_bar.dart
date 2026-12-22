import 'package:evently_app/core/images/app_images.dart';
import 'package:evently_app/core/size/app_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../providers/theme_provider.dart';

typedef OnPressed = void Function()?;

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final OnPressed onSkipPressed;
  final bool hasSkip;
  final Widget? titleWidget;
  final Widget? leadingWidget;
  final List<Widget>? actionList;
  const CustomAppBar({
    super.key,
    this.onSkipPressed,
    this.hasSkip = false,
    this.titleWidget,
    this.actionList,
    this.leadingWidget,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final themeProvider = context.watch<ThemeProvider>();

    final width = context.width;
    final isDark = themeProvider.isDarkMode;

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: Colors.transparent,
      leading: leadingWidget,
      title:
          titleWidget ??
          Image.asset(
            isDark ? EvenlyAppImages.logoDark : EvenlyAppImages.logoLight,
            width: width * 0.36,
          ),

      actions:
          actionList ??
          [
            if (hasSkip)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 16),
                child: TextButton(
                  onPressed: onSkipPressed,
                  style: TextButton.styleFrom(
                    foregroundColor: colorScheme.primary,
                    backgroundColor: colorScheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: colorScheme.primary),
                    ),
                  ),
                  child: Text(
                    localizations.skip,
                    style: textTheme.labelLarge?.copyWith(
                      color: isDark
                          ? colorScheme.onSurface
                          : colorScheme.primary,
                    ),
                  ),
                ),
              ),
          ],
    );
  }
}
