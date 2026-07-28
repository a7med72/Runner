import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Home/presentation/cubit/category_cubit.dart';
import 'package:runnerapp/core/DI/injection.dart';

import '../../../../core/Localization/extension_locale.dart';
import '../../../../core/Widget/app_bar_home.dart';
import '../widgets/category_item.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CategoryCubit>(),
      child: Scaffold(
        appBar: AppBarHome(tittle:context.tr("home"),),
        body: const CategorysItem(),
      ),
    );
  }
}

