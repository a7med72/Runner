import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Collection/presentation/cubit/collection_cubit.dart';
import 'package:runnerapp/core/DI/injection.dart';

import '../../../../core/Widget/app_bar_details.dart';
import '../widgets/collection_item.dart';

class Collection extends StatelessWidget {
  final int categoryId;
  final String tittle;
  const Collection({super.key, required this.categoryId, required this.tittle});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CollectionCubit>(),
      child: Scaffold(
        appBar: AppBarDetails(tittle: tittle),
        body: CollectionsItem(categoryId: categoryId),
      ),
    );
  }
}
