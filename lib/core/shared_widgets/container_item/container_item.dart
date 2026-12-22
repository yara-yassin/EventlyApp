import 'package:flutter/material.dart';

import '../../size/app_size.dart';

class ContainerItem extends StatelessWidget {
  const new({
    super.key,
    this.horizontalPadding,
    this.verticalPadding,
    this.startMargin,
    this.topMargin,
    this.radius,
    this.borderColor,
    this.borderWidth,
    this.child,
    this.containerColor,
    this.height,
    this.width,
    this.image,
    this.alignment,
    this.endMargin,
    this.bottomMargin,
    this.clipBehavior,
  });

  final double? horizontalPadding;
  final double? verticalPadding;
  final double? startMargin;
  final double? endMargin;
  final double? topMargin;
  final double? bottomMargin;
  final double? radius;
  final Color? borderColor;
  final double? borderWidth;
  final Widget? child;
  final Color? containerColor;
  final double? height;
  final DecorationImage? image;
  final double? width;
  final AlignmentGeometry? alignment;
  final Clip? clipBehavior;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: clipBehavior ?? Clip.none,
      height: height,
      width: width,
      alignment: alignment,
      margin: EdgeInsetsDirectional.only(
        top: topMargin ?? 0,
        bottom: bottomMargin ?? 0,
        start: startMargin ?? 0,
        end: endMargin ?? 0,
      ),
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
