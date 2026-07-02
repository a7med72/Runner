import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(NavigationChanged(0));

  int currentIndex = 0;

  void changeTab(int index) {
    if (currentIndex == index) return;

    currentIndex = index;
    emit(NavigationChanged(index));
  }
}
