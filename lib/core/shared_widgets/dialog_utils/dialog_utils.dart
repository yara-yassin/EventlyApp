import 'package:evently_app/core/size/app_size.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static Future<void> showLoading({
    required BuildContext context,
    String? loadingText,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: context.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 16),
            Flexible(
              child: Text(
                loadingText ?? 'Loading...',
                style: context.textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.of(context).pop();
  }

  static Future<void> showMessage({
    required BuildContext context,
    required String message,
    String? title,
    String? posActionName,
    String? negActionName,
    VoidCallback? posAction,
    VoidCallback? negAction,
    bool barrierDismissible = true,
    List<Widget>? actions,
  }) {
    final dialogActions =
        actions ??
        [
          if (negActionName != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                negAction?.call();
              },
              child: Text(
                negActionName,
                style: TextStyle(color: context.colorScheme.primary),
              ),
            ),
          if (posActionName != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                posAction?.call();
              },
              child: Text(
                posActionName,
                style: TextStyle(color: context.colorScheme.primary),
              ),
            ),
        ];

    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (dialogContext) => AlertDialog(
        title: title == null
            ? null
            : Text(
                title,
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.colorScheme.primary,
                ),
              ),
        content: Text(
          message,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.primary,
          ),
        ),
        actions: dialogActions,
      ),
    );
  }
}
