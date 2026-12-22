//
// import 'package:flutter/material.dart';
//
// typedef Validator = String? Function(String?);
// typedef OnVisibilityPressed = void Function();
//
// class CustomTextField extends StatelessWidget {
//   final String hintText;
//   final TextEditingController controller;
//   final Validator validator;
//   final bool isPassword;
//   final bool obscureText;
//   final IconData? prefixIcon;
//   final OnVisibilityPressed? onVisibilityPressed;
//
//   const CustomTextField({
//     super.key,
//     required this.hintText,
//     required this.controller,
//     required this.validator,
//     this.isPassword = false,
//     this.obscureText = false,
//     this.prefixIcon,
//     this.onVisibilityPressed,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorTheme = theme.colorScheme;
//     final textTheme = theme.textTheme;
//
//     return TextFormField(
//       controller: controller,
//       obscureText: obscureText,
//       validator: validator,
//       autovalidateMode: AutovalidateMode.onUserInteraction,
//
//       style: textTheme.bodyLarge?.copyWith(
//         color: colorTheme.onSurface,
//       ),
//
//       decoration: InputDecoration(
//         hintText: hintText,
//
//         hintStyle: textTheme.bodyMedium?.copyWith(
//           color: colorTheme.onSurfaceVariant,
//         ),
//
//         prefixIcon: prefixIcon == null
//             ? null
//             : Icon(
//           prefixIcon,
//           color: colorTheme.onSurfaceVariant,
//         ),
//
//         suffixIcon: isPassword
//             ? IconButton(
//           onPressed: onVisibilityPressed,
//           icon: Icon(
//             obscureText
//                 ? Icons.visibility_off_outlined
//                 : Icons.visibility_outlined,
//             color: colorTheme.onSurfaceVariant,
//           ),
//         )
//             : null,
//
//         filled: true,
//         fillColor: colorTheme.surface,
//
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 15,
//         ),
//
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide.none,
//         ),
//
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide(
//             color: colorTheme.outlineVariant,
//           ),
//         ),
//
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide(
//             color: colorTheme.primary,
//             width: 1.5,
//           ),
//         ),
//
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide(
//             color: colorTheme.error,
//           ),
//         ),
//
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide(
//             color: colorTheme.error,
//             width: 1.5,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../size/app_size.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int maxLines;
  final int? minLines;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? hintColor;
  final Color? textColor;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry contentPadding;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final bool enabled;
  final bool readOnly;
  final AutovalidateMode? autovalidateMode;

  const CustomTextFormField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.minLines,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.hintColor,
    this.textColor,
    this.hintStyle,
    this.textStyle,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 12,
    ),
    this.onChanged,
    this.onFieldSubmitted,
    this.enabled = true,
    this.readOnly = false,
    this.autovalidateMode,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: obscureText ? 1 : maxLines,
      minLines: minLines,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      enabled: enabled,
      readOnly: readOnly,
      autovalidateMode: autovalidateMode,
      style:
          textStyle?.copyWith(color: textColor) ??
          textTheme.bodyLarge?.copyWith(color: colors.onSurface),
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        hintStyle:
            hintStyle?.copyWith(color: hintColor) ??
            TextStyle(color: hintColor),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: fillColor != null,
        fillColor: fillColor,
        contentPadding: contentPadding,
        border: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: borderColor ?? Colors.transparent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: borderColor ?? Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: focusedBorderColor ?? borderColor ?? Colors.transparent,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
