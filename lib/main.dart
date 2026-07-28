import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Localization/local_cubit.dart';
import 'package:runnerapp/core/Routing/app_routre.dart';
import 'package:runnerapp/core/Thems/theme_cubit.dart';
import 'package:runnerapp/runner_app.dart';

import 'package:runnerapp/core/Localization/locale_service.dart';

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependency injection
  await initializeDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (context) => ThemeCubit()),
        BlocProvider<LocaleCubit>(
          create: (context) =>
              LocaleCubit(LocaleService())..loadInitialLocale(),
        ),
      ],
      child: RunnerApp(appRoutre: AppRoutre()),
    ),
  );
}
