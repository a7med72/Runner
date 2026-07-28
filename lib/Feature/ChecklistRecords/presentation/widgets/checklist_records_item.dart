import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/response_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/presentation/cubit/checklist_records_cubit.dart';
import 'package:runnerapp/Feature/ChecklistRecords/presentation/cubit/checklist_records_state.dart';
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Routing/extension_router.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';

import '../../../../core/Routing/routres.dart';
import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Typography/styles.dart';

class ChecklistRecordsItem extends StatefulWidget {
  final int formId;
  final int recordStatus;

  const ChecklistRecordsItem({
    super.key,
    required this.formId,
    required this.recordStatus,
  });

  @override
  State<ChecklistRecordsItem> createState() => _ChecklistRecordsItemState();
}

class _ChecklistRecordsItemState extends State<ChecklistRecordsItem> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ChecklistRecordsCubit>().refresh(
      formId: widget.formId,
      recordStatus: widget.recordStatus,
    );
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 150) {
        context.read<ChecklistRecordsCubit>().loadMore(
          formId: widget.formId,
          recordStatus: widget.recordStatus,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChecklistRecordsCubit, ChecklistRecordsState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          loading: (_) {},
          loaded: (s) =>
              debugPrint('✅ Records loaded: ${s.response.data?.list.length}'),
          error: (e) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 4),
            ),
          ),
        );
      },
      builder: (context, state) {
        return state.map(
          initial: (_) => Center(child: Text(context.tr('no_categories'))),
          loading: (_) => const Center(child: CircularProgressIndicator()),
          loaded: (s) {
            final records = s.response.data?.list ?? [];
            if (records.isEmpty) {
              return Center(child: Text(context.tr('no_categories_found')));
            }
            return ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: records.length,
              itemBuilder: (context, index) => _buildRecordCard(records[index]),
            );
          },
          error: (e) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 30, color: Colors.red),
                8.vh,
                Text(e.message),
                8.vh,
                ElevatedButton(
                  onPressed: () =>
                      context.read<ChecklistRecordsCubit>().refresh(
                        formId: widget.formId,
                        recordStatus: widget.recordStatus,
                      ),
                  child: Text(context.tr('Retry')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRecordCard(ChecklistRecordItem record) {
    final bool isPending = record.recordStatusId == 1;
    final String statusLabel = isPending ? 'Created' : 'Complete';

    return GestureDetector(
      onTap: () {
        context.pushNamed(
          Routre.editCheckList,
          arguments: {
            'formId': record.formId ?? 0,
            'recordId': record.recordId ?? 0,
            'tittle':record.formTitle
          },
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: 12.radius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row: ref + menu icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Text(
                  //   '#${record.formDataRef ?? ''}',
                  //   style: TextStyles.bodyRegularSmall.copyWith(
                  //     color: context.extraColors.text,
                  //   ),
                  // ),
                  // Icon(Icons.more_vert, color: context.extraColors.text),
                ],
              ),
              4.vh,
              // Form title (bold)
              Text(
                record.formDataRef ?? '',
                style: TextStyles.headingBoldSmalltext.copyWith(
                  color: context.extraColors.text,
                ),
              ),
              8.vh,
              // Date row
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: context.extraColors.text,
                  ),
                  6.vw,
                  Text(
                    record.creationDate ?? '',
                    style: TextStyles.bodyRegularSmall.copyWith(
                      color: context.extraColors.text,
                    ),
                  ),
                ],
              ),
              12.vh,
              // Bottom row: status badge + view details
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: context.extraColors.success,
                      borderRadius: 20.radius,
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyles.bodyRegularSmall.copyWith(
                        color: isPending
                            ? context.colors.surface
                            : context.colors.surface,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        context.tr('View Details'),
                        style: TextStyles.bodyRegularSmall.copyWith(
                          color: context.colors.primary,
                        ),
                      ),
                      4.vw,
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: context.colors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
