import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Home/presentation/pages/home.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_bar_button.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_cubit.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_state.dart';

import '../../../Feature/Planner/presentation/pages/planner.dart';
import '../../../Feature/Setting/presentation/pages/setting.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  final pages = const [Home(), Planner(), Setting()];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final cubit = context.read<NavigationCubit>();

        // Ensure index is within valid range
        final index = cubit.currentIndex.clamp(0, pages.length - 1);

        return Scaffold(
          body: SafeArea(
            child: IndexedStack(index: index, children: pages),
          ),

          bottomNavigationBar: BottomNavBar(
            index: index,
            onTap: cubit.changeTab,
          ),
        );
      },
    );
  }
}
