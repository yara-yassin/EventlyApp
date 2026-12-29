import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../../core/images/app_images.dart';
import '../../../core/providers/event_provider.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/size/app_size.dart';
import '../../../core/utils/firebase_utils.dart';
import '../../favorite_screen/widgets/event_item.dart';

class EventsSection extends StatefulWidget {
  const EventsSection({super.key});

  @override
  State<EventsSection> createState() => _EventsSectionState();
}

class _EventsSectionState extends State<EventsSection> {
  @override
  void initState() {
    super.initState();
    getEvents();
  }

  void getEvents() async {
    final userId = context.read<UserProvider>().currentUser?.id;

    if (userId == null) return;

    final events = await FirebaseUtils.readEventsFromFirestore(userId);

    if (!mounted) return;

    context.read<EventProvider>().updateEvents(events);
  }

  @override
  Widget build(BuildContext context) {
    final events = context.watch<EventProvider>().events;
    if (events.isEmpty) {
      return Column(
        spacing: context.height * 0.005,
        children: [
          SizedBox(height: context.height * 0.06),
          Lottie.asset(EvenlyAppImages.emptyLight),
          Text(context.localization.noEvents),
        ],
      );
    }

    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) => EventItem(event: events[index]),
        separatorBuilder: (context, index) =>
            SizedBox(height: context.height * 0.02),
        itemCount: events.length,
      ),
    );
  }
}
