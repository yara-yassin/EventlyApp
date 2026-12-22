import 'package:evently_app/features/home_screen/widgets/home_header.dart';
import 'package:flutter/material.dart';

import '../../../core/size/app_size.dart';
import '../widgets/category_section.dart';
import '../widgets/events_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = context.appTheme;
    var colors = context.colorScheme;
    var localizations = context.localization;
    var height = context.height;
    return Column(
      spacing: height * 0.02,
      children: [HeaderSection(), CategorySection(), EventsSection()],
    );
  }
}
