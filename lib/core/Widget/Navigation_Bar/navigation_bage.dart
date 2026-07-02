import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Home/presentation/pages/home.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_bar_button.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_cubit.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_state.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  final pages = const [
    Home(),
   
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final cubit = context.read<NavigationCubit>();

        return Scaffold(
          body: IndexedStack(index: cubit.currentIndex, children: pages),

          bottomNavigationBar: BottomNavBar(
            index: cubit.currentIndex,
            onTap: cubit.changeTab,
          ),
        );
      },
    );
  }
}
