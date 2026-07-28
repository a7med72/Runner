import 'package:flutter/material.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';

class BottomNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;

  const BottomNavBar({super.key, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: onTap,
      // // Height
      // height: 72,

      // Background
      backgroundColor: context.colors.primary,

      // Selected item indicator
      indicatorColor: context.colors.surface,

      // Remove shadow
      elevation: 0,

      // Label behavior
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home, color: context.extraColors.text),
          label: 'Home',
        ),

        NavigationDestination(
          icon: Icon(Icons.calendar_month_outlined),
          selectedIcon: Icon(
            Icons.calendar_month_sharp,
            color: context.extraColors.text,
          ),
          label: 'Calendar',
        ),

        NavigationDestination(
          icon: const Icon(Icons.settings),
          selectedIcon: Icon(Icons.settings, color: context.extraColors.text),
          label: 'Setting',
        ),
      ],
    );
  }
}
