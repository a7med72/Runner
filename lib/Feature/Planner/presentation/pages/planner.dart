import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Planner/presentation/cubit/planner_cubit.dart';
import 'package:runnerapp/Feature/Planner/presentation/widgets/planner_item.dart';
import 'package:runnerapp/core/DI/injection.dart';

import '../../../../core/Localization/extension_locale.dart';
import '../../../../core/Widget/app_bar_home.dart';


class Planner extends StatelessWidget {
  const Planner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PlannerCubit>(),
      child:  Scaffold(appBar: AppBarHome(tittle: context.tr('planner'),), body: PlannerItemWidget()),
    );
  }
}
