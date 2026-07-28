import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:runnerapp/core/Localization/app_localization.dart';
import 'package:runnerapp/core/Localization/local_cubit.dart';
import 'package:runnerapp/core/Network/logout_handler.dart';
import 'package:runnerapp/core/Routing/app_routre.dart';
import 'package:runnerapp/core/Routing/initial_route_helper.dart';
import 'package:runnerapp/core/Thems/Theme/app_theme.dart';
import 'package:runnerapp/core/Thems/theme_cubit.dart';

class RunnerApp extends StatefulWidget {
  final AppRoutre appRoutre;
  const RunnerApp({super.key, required this.appRoutre});

  @override
  State<RunnerApp> createState() => _RunnerAppState();
}

class _RunnerAppState extends State<RunnerApp> {
  String? _initialRoute;

  @override
  void initState() {
    super.initState();
    _determineInitialRoute();
  }

  Future<void> _determineInitialRoute() async {
    final route = await InitialRouteHelper.getInitialRoute();
    setState(() {
      _initialRoute = route;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Show loading while determining initial route
    if (_initialRoute == null) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) {
            return FutureBuilder(
              future: AppLocalization(locale).load(),
              builder: (context, snapshot) {
                return ScreenUtilInit(
                  designSize: const Size(375, 812),
                  minTextAdapt: true,
                  child: MaterialApp(
                    debugShowCheckedModeBanner: false,

                    // ✅ Global navigator key for logout and navigation from anywhere
                    navigatorKey: LogoutHandler.navigatorKey,

                    // ✅ Themes
                    theme: AppTheme.light,
                    darkTheme: AppTheme.dark,
                    themeMode: themeMode,

                    // ✅ Localization
                    locale: locale,

                    supportedLocales: const [Locale('en'), Locale('ar')],

                    localizationsDelegates: const [
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],

                    // ✅ Routing with dynamic initial route
                    initialRoute: _initialRoute,
                    onGenerateRoute: widget.appRoutre.generateRoute,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
