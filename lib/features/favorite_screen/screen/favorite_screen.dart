import 'package:evently_app/core/size/app_size.dart';
import 'package:flutter/material.dart';

import '../../../core/shared_widgets/custom_text_field/custom_text_field.dart';
import '../widgets/event_item.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    var colors = context.colorScheme;
    var localizations = context.localization;
    var height = context.height;
    return Column(
      spacing: height * 0.02,
      children: [
        // CustomTextField(
        //   controller: searchController,
        //   fillColor: colors.surface,
        //   borderColor: colors.outlineVariant,
        //   hintText: localizations.searchForEvent,
        //   hintStyle: theme.inputDecorationTheme.hintStyle,
        //   suffixIcon: Icon(Icons.search_outlined, color: colors.outline),
        //   focusedBorderColor: colors.primary,
        // ),
        // Expanded(
        //   child: ListView.separated(
        //     itemBuilder: (context, index) => EventItem(),
        //     separatorBuilder: (context, index) =>
        //         SizedBox(height: height * 0.02),
        //     itemCount: 5,
        //   ),
        // ),
      ],
    );
  }
}
