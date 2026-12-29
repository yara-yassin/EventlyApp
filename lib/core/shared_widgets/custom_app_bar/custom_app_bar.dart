import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../images/app_images.dart';
import '../../providers/theme_provider.dart';
import '../../size/app_size.dart';
import '../custom_elevated_button/custom_elevated_button.dart';


PreferredSizeWidget buildCustomAppBar({
  OnPressed? onSkipPressed,
  bool hasSkip = false,
  Widget? titleWidget,
  Widget? leadingWidget,
  List<Widget>? actionList,
  required BuildContext context,
}) {
  final localizations = AppLocalizations.of(context)!;
  final isDark = context.watch<ThemeProvider>().isDarkMode;

  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  return AppBar(
    automaticallyImplyLeading: false,
    centerTitle: true,
    elevation: 0,
    backgroundColor: Colors.transparent,
    leading: leadingWidget,
    title:
        titleWidget ??
        Image.asset(
          isDark ? EvenlyAppImages.logoDark : EvenlyAppImages.logoLight,
          width: context.width * 0.36,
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
                    color: isDark ? colorScheme.onSurface : colorScheme.primary,
                  ),
                ),
              ),
            ),
        ],
  );
}
