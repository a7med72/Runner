import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Notification/presentation/cubit/notification_cubit.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Widget/app_bar_details.dart';

import '../widgets/notification_item.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationCubit>(),
      child: Scaffold(
        appBar: AppBarDetails(tittle: context.tr("notification")),
        body: const NotificationItemWidget(),
      ),
    );
  }
}
