import 'package:evently_app/core/images/app_images.dart';
import 'package:flutter/material.dart';

typedef OnPressed = void Function()?;

class CustomElevatedButton extends StatelessWidget {
  final double height;
  final ColorScheme colorTheme;
  final TextTheme textTheme;
  final String text;
  final OnPressed onButtonPressed;
  final bool isOutlined;
  final double? radius;
  final bool? isLoading;
  const CustomElevatedButton({
    super.key,
    required this.height,
    required this.colorTheme,
    required this.textTheme,
    required this.text,
    required this.onButtonPressed,
    this.isOutlined = false,
    this.radius,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height * 0.052,
      child: ElevatedButton(
        onPressed: onButtonPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? colorTheme.surface : colorTheme.primary,

          foregroundColor: isOutlined
              ? colorTheme.primary
              : colorTheme.onPrimary,

          elevation: 0,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 12),
          ),

          side: isOutlined
              ? BorderSide(color: colorTheme.outlineVariant)
              : BorderSide.none,
        ),

        child: isLoading ?? false
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : isOutlined
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 12,
                children: [
                  Image.asset(
                    EvenlyAppImages.googleLogo,
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                  Text(
                    text,
                    style: textTheme.titleMedium?.copyWith(
                      color: colorTheme.primary,
                    ),
                  ),
                ],
              )
            : Text(
                text,
                style: textTheme.titleMedium?.copyWith(
                  color: colorTheme.onPrimary,
                ),
              ),
      ),
    );
  }
}
