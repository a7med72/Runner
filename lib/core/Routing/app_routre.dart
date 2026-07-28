import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';
import 'package:runnerapp/Feature/Auth/presentation/pages/login.dart';
import 'package:runnerapp/Feature/Collection/presentation/cubit/collection_cubit.dart';
import 'package:runnerapp/Feature/EditCheckList/presentation/cubit/editCheckList_cubit.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Routing/routres.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_bage.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_cubit.dart';

import '../../Feature/ChecklistRecords/presentation/pages/checklist_records_page.dart';
import '../../Feature/Collection/presentation/pages/collection.dart';
import '../../Feature/EditCheckList/presentation/pages/edit_check_list.dart';
import '../../Feature/Home/presentation/cubit/category_cubit.dart';
import '../../Feature/Home/presentation/pages/home.dart';
import '../../Feature/Notification/presentation/cubit/notification_cubit.dart';
import '../../Feature/Notification/presentation/pages/notification.dart';
import '../../Feature/Planner/presentation/cubit/planner_cubit.dart';
import '../../Feature/Planner/presentation/pages/planner.dart';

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

      case Routre.home:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<CategoryCubit>(),
            child: Home(),
          ),
        );
      case Routre.planner:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<PlannerCubit>(),
            child: Planner(),
          ),
        );

      case Routre.notification:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<NotificationCubit>(),
            child: Notifications(),
          ),
        );
      case Routre.editCheckList:
        final editArgs = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (_) => getIt<EditCheckListCubit>(),
            child: EditCheckList(
              formId: editArgs['formId'] as int,
              recordId: editArgs['recordId'] as int,
              tittle:editArgs['tittle'] as String,
            ),
          ),
        );

      case Routre.collection:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<CollectionCubit>(),
            child: Collection(
              categoryId: args['categoryId'] as int,
              tittle: args['tittle'] as String,
            ),
          ),
        );

      case Routre.checklistRecords:
        final crArgs = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => ChecklistRecordsPage(
            formId: crArgs['formId'] as int,
            title: crArgs['title'] as String,
          ),
        );
        case Routre.editCheckList:
        final crArgs = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => ChecklistRecordsPage(
            formId: crArgs['formId'] as int,
            title: crArgs['title'] as String,
          ),
        );

      default:
        return null;
    }
  }
}
