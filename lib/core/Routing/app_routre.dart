import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';
import 'package:runnerapp/Feature/Auth/presentation/pages/login.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Routing/routres.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_bage.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_cubit.dart';

class AppRoutre {
  Route? generateRoute(RouteSettings settings) {
        // final argrments = settings.arguments;
    switch (settings.name) {
      case Routre.login:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<AuthCubit>(),
            child: Login(),
          ),
        );

      case Routre.navigationBar:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<NavigationCubit>(),
            child: NavigationPage(),
          ),
        );

      default:
        return null;
    }
  }
}
