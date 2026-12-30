import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../../core/images/app_images.dart';
import '../../../core/providers/event_provider.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/size/app_size.dart';
import '../../favorite_screen/widgets/event_item.dart';

class EventsSection extends StatefulWidget {
  const EventsSection({super.key});

  @override
  State<EventsSection> createState() => _EventsSectionState();
}

class _EventsSectionState extends State<EventsSection> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getEvents();
  }

  Future<void> getEvents() async {
    if (!mounted) return;
    final userId = context.read<UserProvider>().currentUser?.id;
    if (userId == null) return;

    await context.read<EventProvider>().loadEvents(userId);
  }

  @override
  Widget build(BuildContext context) {
    final eventProvider = context.watch<EventProvider>();
    final events = eventProvider.events;

    return Expanded(
      child: eventProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : events.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(EvenlyAppImages.emptyLight),
                Text(context.localization.noEvents),
              ],
            )
          : ListView.separated(
              itemBuilder: (context, index) => EventItem(event: events[index]),
              separatorBuilder: (context, index) =>
                  SizedBox(height: context.height * 0.02),
              itemCount: events.length,
            ),
    );
  }
}
