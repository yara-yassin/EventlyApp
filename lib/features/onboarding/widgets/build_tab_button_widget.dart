import 'package:flutter/material.dart';

Widget buildTabButton({
  required BuildContext context,
  required String title,
  required double width,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  final isDark = colorScheme.brightness == Brightness.dark;

  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: width,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.primary),
        color: isSelected ? colorScheme.primary : colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: textTheme.labelLarge?.copyWith(
          color: isSelected
              ? colorScheme.onPrimary
              : isDark
              ? colorScheme.onSurface
              : colorScheme.primary,
        ),
      ),
    ),
  );
}
