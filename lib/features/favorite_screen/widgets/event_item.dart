import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/fonts/font_weights.dart';
import '../../../core/model/category_model.dart';
import '../../../core/model/event_model.dart';
import '../../../core/providers/event_provider.dart';
import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/shared_widgets/container_item/container_item.dart';
import '../../../core/size/app_size.dart';

class EventItem extends StatelessWidget {
  final EventModel event;

  const EventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var textTheme = context.textTheme;
    var colors = context.colorScheme;
    var height = context.height;
    var width = context.width;
    var localProvider = context.watch<LocaleProvider>();
    final categories = CategoryModel.getAllCategories(context.localization);
    final themeProvider = context.watch<ThemeProvider>();
    final category = categories.firstWhere(
      (category) => category.id == event.categoryId,
    );

    final eventImage = category.getCategoryImage(themeProvider.isDarkMode);
    final isFavorite = context.watch<EventProvider>().events.any(
      (item) => item.eventId == event.eventId && item.isFavorite,
    );

    final userId = context.read<UserProvider>().currentUser?.id;
    return ContainerItem(
      height: height * 0.25,
      horizontalPadding: width * 0.02,
      verticalPadding: height * 0.01,
      radius: 16,
      image: DecorationImage(image: AssetImage(eventImage), fit: BoxFit.fill),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ContainerItem(
            horizontalPadding: width * 0.02,
            verticalPadding: height * 0.01,
            child: Text(
              event.date == null
                  ? ''
                  : DateFormat(
                      'dd MMM',
                      localProvider.languageCode,
                    ).format(event.date!),
              style: textTheme.bodyMedium!.copyWith(
                color: colors.primary,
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
                    event.title ?? '',
                    style: textTheme.bodySmall!.copyWith(
                      color: colors.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    if (userId == null) return;

                    context.read<EventProvider>().toggleFavorite(event, userId);
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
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
