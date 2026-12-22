import 'package:flutter/material.dart';

import '../../fonts/font_weights.dart';
import '../../model/category_model.dart';
import '../../size/app_size.dart';
import '../container_item/container_item.dart';

class CustomCategoryItem extends StatelessWidget {
  const CustomCategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    this.onTap,
  });

  final CategoryModel category;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;

    return InkWell(
      onTap: onTap,
      child: ContainerItem(
        containerColor: isSelected
            ? colors.primary
            : colors.surfaceContainerHigh,
        borderColor: isSelected ? Colors.transparent : colors.outlineVariant,
        borderWidth: 1,
        horizontalPadding: context.width * 0.04,
        verticalPadding: context.height * 0.01,
        radius: 16,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: context.width * 0.02,
          children: [
            Icon(
              category.icon,
              color: isSelected ? colors.onPrimary : colors.primary,
            ),
            Text(
              category.name,
              style: textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeightHelper.medium,
                color: isSelected ? colors.onPrimary : colors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
