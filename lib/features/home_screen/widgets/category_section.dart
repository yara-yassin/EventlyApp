import 'package:evently_app/core/colors/app_light_colors.dart';
import 'package:evently_app/core/model/category_model.dart';
import 'package:flutter/material.dart';

import '../../../core/shared_widgets/category_item/custom_category_items.dart';
import '../../../core/size/app_size.dart';

class CategorySection extends StatefulWidget {
  const CategorySection({super.key});

  @override
  State<CategorySection> createState() => _CategorySectionState();
}

class _CategorySectionState extends State<CategorySection> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    var localizations = context.localization;
    List<CategoryModel> categoriesList = CategoryModel.getAllCategories(
      localizations,
    );

    return DefaultTabController(
      length: categoriesList.length,
      child: TabBar(
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerColor: EventlyLightAppColors.transparentColor,
        indicatorColor: EventlyLightAppColors.transparentColor,
        labelPadding: EdgeInsets.symmetric(horizontal: context.width * 0.02),
        tabs: categoriesList.map((category) {
          return CustomCategoryItem(
            category: category,
            isSelected: selectedIndex == categoriesList.indexOf(category),
          );
        }).toList(),
      ),
    );
  }
}
