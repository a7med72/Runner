import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/ChecklistRecords/presentation/cubit/checklist_records_cubit.dart';
import 'package:runnerapp/Feature/ChecklistRecords/presentation/widgets/checklist_records_item.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';
import 'package:runnerapp/core/Widget/app_bar_details.dart';

import '../../../../core/Localization/extension_locale.dart';
import '../../../../core/Thems/Typography/styles.dart';

class ChecklistRecordsPage extends StatelessWidget {
  final int formId;
  final String title;

  const ChecklistRecordsPage({
    super.key,
    required this.formId,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBarDetails(tittle: title),
        body: Column(
          children: [
            TabBar(
              indicatorColor: context.colors.primary,
              indicatorWeight: 4.5,
              labelColor: context.colors.primary,
              unselectedLabelColor: context.extraColors.borderColor,
              labelStyle: TextStyles.bodyRegularMedium,
              unselectedLabelStyle: TextStyles.bodyRegularMedium,
              tabs: [
                Tab(text: context.tr('Pending')),
                Tab(text: context.tr('Complete')),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  BlocProvider(
                    create: (_) => getIt<ChecklistRecordsCubit>(),
                    child: ChecklistRecordsItem(
                      formId: formId,
                      recordStatus: 1,
                    ),
                  ),
                  BlocProvider(
                    create: (_) => getIt<ChecklistRecordsCubit>(),
                    child: ChecklistRecordsItem(
                      formId: formId,
                      recordStatus: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
