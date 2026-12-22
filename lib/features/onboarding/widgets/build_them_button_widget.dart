import 'package:flutter/material.dart';

Widget buildThemeButton({
  required BuildContext context,
  required IconData icon,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  final colorScheme = Theme.of(context).colorScheme;

  final isDark = colorScheme.brightness == Brightness.dark;

  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 66,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.primary),
        color: isSelected ? colorScheme.primary : colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        color: isSelected
            ? colorScheme.onPrimary
            : isDark
            ? colorScheme.onSurface
            : colorScheme.primary,
        size: 23,
      ),
    ),
  );
}
