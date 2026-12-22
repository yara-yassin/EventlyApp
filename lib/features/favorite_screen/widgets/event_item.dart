import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/fonts/font_weights.dart';
import '../../../core/images/app_images.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/shared_widgets/container_item/container_item.dart';
import '../../../core/size/app_size.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    var textTheme = context.textTheme;
    var colors = context.colorScheme;
    var localizations = context.localization;
    var height = context.height;
    var width = context.width;
    final themeProvider = context.watch<ThemeProvider>();
    return ContainerItem(
      height: height * 0.25,
      horizontalPadding: width * 0.02,
      verticalPadding: height * 0.01,
      radius: 16,
      image: DecorationImage(
        image: AssetImage(
          themeProvider.isDarkMode
              ? EvenlyAppImages.meetingDark
              : EvenlyAppImages.meetingLight,
        ),
        fit: BoxFit.fill,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ContainerItem(
            horizontalPadding: width * 0.02,
            verticalPadding: height * 0.01,
            child: Text(
              "21 Jan",
              style: textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeightHelper.bold,
              ),
            ),
          ),
          ContainerItem(
            horizontalPadding: width * 0.02,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    localizations.meetingDescription,
                    style: textTheme.bodySmall!.copyWith(
                      color: colors.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.favorite_border,
                    color: colors.primary,
                    size: 23,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
