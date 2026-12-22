import 'package:flutter/material.dart';

import '../../../core/size/app_size.dart';
import '../../favorite_screen/widgets/event_item.dart';

class EventsSection extends StatelessWidget {
  const EventsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) => EventItem(),
        separatorBuilder: (context, index) =>
            SizedBox(height: context.height * 0.02),
        itemCount: 5,
      ),
    );
  }
}
