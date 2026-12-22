import 'package:flutter/material.dart';

import '../../../core/size/app_size.dart';
import '../../favorite_screen/screen/favorite_screen.dart';
import '../../home_screen/screen/home_screen.dart';
import '../../profile_screen/screen/profile_screen.dart';

class ScreenTabs extends StatefulWidget {
  const ScreenTabs({super.key, this.onAddEvent});
  final VoidCallback? onAddEvent;
  @override
  State<ScreenTabs> createState() => _ScreenTabsState();
}

class _ScreenTabsState extends State<ScreenTabs> {
  int selectedIndex = 0;

  final List<Widget> tabsList = [
    HomeScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final textTheme = context.textTheme;

    final localizations = context.localization;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: tabsList[selectedIndex],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: (int index) {
          setState(() {
            selectedIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        backgroundColor: colors.surface,

        selectedItemColor: colors.primary,
        unselectedItemColor: colors.onSurfaceVariant,

        selectedLabelStyle: textTheme.labelSmall?.copyWith(
          color: colors.primary,
        ),

        unselectedLabelStyle: textTheme.labelSmall?.copyWith(
          color: colors.onSurfaceVariant,
        ),

        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home_filled),
            label: localizations.home,
          ),

          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite_border_outlined),
            activeIcon: const Icon(Icons.favorite_rounded),
            label: localizations.favorite,
          ),

          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: localizations.profile,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
            widget.onAddEvent ??
            () {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(localizations.plus)));
            },
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 26),
      ),
    );
  }
}

// toDo: glass bottom:
// import 'package:flutter/material.dart';
//
// import '../../../core/shared_widgets/liquid_bottom_nav_bar/liquid_bottom_navigation.dart';
// import '../../../core/shared_widgets/liquid_bottom_nav_bar/liquid_nav_item.dart';
// import '../../../l10n/app_localizations.dart';
// import '../../favorite_screen/screen/favorite_screen.dart';
// import '../../home_screen/screen/home_screen.dart';
// import '../../profile_screen/screen/profile_screen.dart';
//
// class ScreenTabs extends StatefulWidget {
//   const ScreenTabs({super.key, this.onAddEvent});
//
//   final VoidCallback? onAddEvent;
//
//   @override
//   State<ScreenTabs> createState() => _ScreenTabsState();
// }
//
// class _ScreenTabsState extends State<ScreenTabs> {
//   int selectedIndex = 0;
//
//   final List<Widget> tabsList = [
//     HomeScreen(),
//     FavoriteScreen(),
//     ProfileScreen(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;
//     final localizations = AppLocalizations.of(context)!;
//
//     return Scaffold(
//       extendBody: true,
//       body: tabsList[selectedIndex],
//
//       bottomNavigationBar: LiquidBottomNavigation(
//         selectedIndex: selectedIndex,
//         onTap: (index) {
//           setState(() {
//             selectedIndex = index;
//           });
//         },
//         items: [
//           LiquidNavItem(
//             icon: Icons.home_outlined,
//             activeIcon: Icons.home_filled,
//             label: localizations.home,
//           ),
//           LiquidNavItem(
//             icon: Icons.favorite_border,
//             activeIcon: Icons.favorite,
//             label: localizations.favorite,
//           ),
//           LiquidNavItem(
//             icon: Icons.person_outline,
//             activeIcon: Icons.person,
//             label: localizations.profile,
//           ),
//         ],
//       ),
//         floatingActionButton: FloatingActionButton(
//         onPressed:
//             widget.onAddEvent ??
//             () {
//               ScaffoldMessenger.of(context)
//                   .showSnackBar(SnackBar(content: Text(localizations.plus)));
//             },
//         backgroundColor: colors.primary,
//         foregroundColor: colors.onPrimary,
//         shape: const CircleBorder(),
//         child: const Icon(Icons.add, size: 26),
//       ),
//
//       // Keep your existing FloatingActionButton
//     );
//   }
// }
