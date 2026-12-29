import 'package:evently_app/core/size/app_size.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CustomFlutterToast {
  static void show({
    required String message,
    Color? backgroundColor,
    Color? textColor,
    ToastGravity? gravity,
    Toast? length,
    required BuildContext context,
  }) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: backgroundColor ?? context.colorScheme.primary,
      textColor: textColor ?? context.colorScheme.onPrimary,
      gravity: gravity ?? ToastGravity.BOTTOM,
      toastLength: length ?? Toast.LENGTH_SHORT,
    );
  }
}
