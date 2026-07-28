import 'package:flutter/material.dart';
import '../../../../../core/Localization/extension_locale.dart';
import '../../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../../core/Widget/drob-down-list-customer.dart';
import '../../../../../core/Widget/text_field_customer.dart';
import '../../../data/models/response_editCheckList.dart';
import '../../../data/models/visit_types_response.dart';
import '../../../domain/services/visit_service.dart';

class VisitInfoSection extends StatelessWidget {
  final EditCheckListResponse response;
  final List<VisitTypeItem> visitTypes;
  final String? visitStatus;
  final String? visitStartTime;
  final VisitTypeItem? selectedVisitType;
  final Function(VisitTypeItem?) onVisitTypeChanged;

  const VisitInfoSection({
    super.key,
    required this.response,
    required this.visitTypes,
    required this.visitStatus,
    required this.visitStartTime,
    required this.selectedVisitType,
    required this.onVisitTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final visitDate = VisitService.getVisitDate(response);
    final formattedDate = VisitService.formatVisitDate(visitDate);
    final customerName = VisitService.getCustomerName(response);
    final period = VisitService.getPeriod(response);
    final balance = VisitService.getCustomerBalance(response);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Visit Status
        TextFieldCustomer(
          controller: TextEditingController(
            text: visitStatus ?? response.getRecordValue('visitStatus') ?? '',
          ),
          labelText:
              visitStatus ?? response.getRecordValue('visitStatus') ?? '',
          label: context.tr("status_visit"),
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Visit Date
        TextFieldCustomer(
          controller: TextEditingController(text: formattedDate),
          labelText: formattedDate,
          label: context.tr("date_visit"),
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Visit Time
        TextFieldCustomer(
          controller: TextEditingController(
            text:
                visitStartTime ??
                response.getRecordValue('visitStartTime') ??
                '',
          ),
          labelText:
              visitStartTime ??
              response.getRecordValue('visitStartTime') ??
              'Auto Filled After Start Visit',
          label: context.tr("time_visit"),
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Visit Type Dropdown
        DropdownCustomer<VisitTypeItem>(
          value: selectedVisitType,
          items: visitTypes
              .map(
                (type) => DropdownMenuItem<VisitTypeItem>(
                  value: type,
                  child: Text(type.name),
                ),
              )
              .toList(),
          onChanged: onVisitTypeChanged,
          validator: (_) => null,
          labelText:
              selectedVisitType?.name ??
              response.getRecordValue('visitType') ??
              context.tr("type_visit"),
          label: "${context.tr("type_visit")} *",
          enabled: true,
        ),
        12.vh,

        // Customer
        TextFieldCustomer(
          controller: TextEditingController(text: customerName),
          labelText: customerName.isEmpty ? 'No Customer' : customerName,
          label: context.tr("customer"),
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Period
        TextFieldCustomer(
          controller: TextEditingController(text: period),
          labelText: period.isEmpty ? 'No Period' : period,
          label: context.tr("period"),
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Customer Balance
        TextFieldCustomer(
          controller: TextEditingController(text: balance),
          labelText: balance.isEmpty ? '0' : balance,
          label: "Customer Balance",
          validator: (value) => null,
          keyboardType: TextInputType.number,
          enabled: false,
        ),
      ],
    );
  }
}
