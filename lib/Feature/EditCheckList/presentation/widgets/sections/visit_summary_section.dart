import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../../core/Localization/extension_locale.dart';
import '../../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../../core/Thems/Theme/theme_extensions.dart';
import '../../../../../core/Thems/Typography/styles.dart';
import '../../../../../core/Widget/attachment_widget.dart';
import '../../../../../core/Widget/text_field_customer.dart';
import '../../../data/models/response_editCheckList.dart';

class VisitSummarySection extends StatelessWidget {
  final TextEditingController totalAmountController;
  final String? visitEndTime;
  final String? visitDuration;
  final EditCheckListResponse response;
  final List<File> generalAttachments;
  final Function(List<File>) onAttachmentsChanged;

  const VisitSummarySection({
    super.key,
    required this.totalAmountController,
    required this.visitEndTime,
    required this.visitDuration,
    required this.response,
    required this.generalAttachments,
    required this.onAttachmentsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // General Attachments
        Container(
          padding: 16.allPadding,
          decoration: BoxDecoration(
            border: Border.all(
              color: context.extraColors.borderColor,
              width: 1,
            ),
            borderRadius: 12.radius,
            color: context.colors.surface,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr("general_attachment").toUpperCase(),
                style: TextStyles.headingBoldMedium.copyWith(
                  color: context.extraColors.text,
                ),
              ),
              16.vh,
              AttachmentWidget(
                label: context.tr("general_attachment"),
                attachments: generalAttachments,
                onAttachmentsChanged: onAttachmentsChanged,
              ),
            ],
          ),
        ),
        24.vh,

        // Total Amount
        TextFieldCustomer(
          controller: totalAmountController,
          labelText: totalAmountController.text.isEmpty
              ? "0.00"
              : totalAmountController.text,
          label: "Total Amount",
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Visit End Date
        TextFieldCustomer(
          controller: TextEditingController(text: visitEndTime ?? ''),
          labelText: visitEndTime ?? "Auto Filled After End Visit",
          label: "Visit End Date",
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Visit Duration
        TextFieldCustomer(
          controller: TextEditingController(text: visitDuration ?? ''),
          labelText: visitDuration ?? "Calculated Automatically",
          label: "Visit Duration (HH:MM:SS)",
          validator: (value) => null,
          enabled: false,
        ),
        12.vh,

        // Customer Total Visits
        TextFieldCustomer(
          controller: TextEditingController(
            text: response.getRecordValue('customerTotalVisits') ?? '7',
          ),
          labelText: response.getRecordValue('customerTotalVisits') ?? '7',
          label: "Customer Total Visits",
          validator: (value) => null,
          enabled: false,
        ),
      ],
    );
  }
}
