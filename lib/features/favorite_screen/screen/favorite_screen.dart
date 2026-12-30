import 'package:evently_app/core/images/app_images.dart';
import 'package:evently_app/core/size/app_size.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/event_provider.dart';
import '../../../core/providers/user_provider.dart';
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
  void initState() {
    super.initState();
    reloadEvents();
  }

  Future<void> reloadEvents() async {
    if (!mounted) return;
    final userId = context.read<UserProvider>().currentUser?.id;
    if (userId == null) return;

    await context.read<EventProvider>().loadEvents(userId);
  }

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
    final eventProvider = context.watch<EventProvider>();
    final favoriteEvents = eventProvider.favoriteEvents;
    final isLoading = eventProvider.isLoading;

    return Column(
      spacing: height * 0.02,
      children: [
        CustomTextField(
          controller: searchController,
          fillColor: colors.surface,
          borderColor: colors.outlineVariant,
          hintText: localizations.searchForEvent,
          hintStyle: theme.inputDecorationTheme.hintStyle,
          suffixIcon: Icon(Icons.search_outlined, color: colors.outline),
          focusedBorderColor: colors.primary,
        ),
        Expanded(
          child: isLoading
              ? Center(child: CircularProgressIndicator(color: colors.primary))
              : favoriteEvents.isEmpty
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset(EvenlyAppImages.noFavorite),
                    Text(localizations.noFavorites),
                  ],
                )
              : ListView.separated(
                  itemBuilder: (context, index) {
                    return EventItem(event: favoriteEvents[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height * 0.02);
                  },
                  itemCount: favoriteEvents.length,
                ),
        ),
      ],
    );
  }
}
