import 'package:flutter/material.dart';

import '../../../core/size/app_size.dart';

typedef TextOnPressed = void Function()?;

class ChooseRow extends StatelessWidget {
  const ChooseRow({
    super.key,
    required this.icon,
    required this.eventText,
    required this.chooseText,
    required this.textOnPressed,
  });

  final IconData icon;
  final String chooseText;
  final String eventText;
  final TextOnPressed textOnPressed;
  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;
    final width = context.width;
    return Row(
      spacing: width * 0.02,
      children: [
        Icon(icon),
        Text(eventText, style: textTheme.bodyLarge!.copyWith(fontSize: 16)),
        Spacer(),
        TextButton(

          onPressed: textOnPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            chooseText,
            style: textTheme.bodyMedium?.copyWith(
              color: colors.primary,
              decoration: TextDecoration.underline,
              decorationColor: colors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
