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
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getEvents();
  }

  Future<void> getEvents() async {
    final userId = context.read<UserProvider>().currentUser?.id;

    if (userId == null) {
      setState(() => isLoading = false);
      return;
    }

    try {
      final events = await FirebaseUtils.readEventsFromFirestore(userId);

      if (!mounted) return;

      context.read<EventProvider>().updateEvents(events);
    } catch (e) {
      debugPrint('Get Events Error: $e');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Expanded(child: Center(child: CircularProgressIndicator()));
    }

    final events = context.watch<EventProvider>().events;

    if (events.isEmpty) {
      return Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(EvenlyAppImages.emptyLight),
            Text(context.localization.noEvents),
          ],
        ),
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
