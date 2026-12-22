import 'package:flutter/material.dart';

import '../../size/app_size.dart';

class ContainerItem extends StatelessWidget {
  const new({
    super.key,
    this.horizontalPadding,
    this.verticalPadding,
    this.radius,
    this.borderColor,
    this.borderWidth,
    this.child,
    this.containerColor,
    this.height,
    this.image,
  });

  final double? horizontalPadding;
  final double? verticalPadding;
  final double? radius;
  final Color? borderColor;
  final double? borderWidth;
  final Widget? child;
  final Color? containerColor;
  final double? height;
  final DecorationImage? image;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding ?? 0,
        vertical: verticalPadding ?? 0,
      ),
      decoration: BoxDecoration(
        image: image,
        color: containerColor ?? context.appTheme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(radius ?? 8),
        border: Border.all(
          width: borderWidth ?? 2,
          color: borderColor ?? context.colorScheme.outlineVariant,
        ),
      ),
      child: child,
    );
  }
}
