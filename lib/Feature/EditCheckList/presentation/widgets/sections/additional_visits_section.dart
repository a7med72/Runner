import 'package:flutter/material.dart';
import '../../../../../core/Localization/extension_locale.dart';
import '../../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../../core/Thems/Theme/theme_extensions.dart';
import '../../../../../core/Thems/Typography/styles.dart';
import '../../../../../core/Widget/attachment_widget.dart';
import '../../../../../core/Widget/button_customer.dart';
import '../../../../../core/Widget/drob-down-list-customer.dart';
import '../../../../../core/Widget/text_field_customer.dart';
import '../../../data/models/visit_types_response.dart';
import '../../../domain/models/additional_visit_entry.dart';

class AdditionalVisitsSection extends StatelessWidget {
  final List<AdditionalVisitEntry> additionalVisits;
  final List<VisitTypeItem> visitTypes;
  final bool isVisitStarted;
  final VoidCallback onAddVisit;
  final Function(String) onDeleteVisit;
  final Function(AdditionalVisitEntry, VisitTypeItem?) onVisitTypeChanged;
  final Function(AdditionalVisitEntry, List) onAttachmentsChanged;

  const AdditionalVisitsSection({
    super.key,
    required this.additionalVisits,
    required this.visitTypes,
    required this.isVisitStarted,
    required this.onAddVisit,
    required this.onDeleteVisit,
    required this.onVisitTypeChanged,
    required this.onAttachmentsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section Header with Add Button
        Container(
          padding: 16.allPadding,
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: 12.radius,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "ADDITIONAL VISIT INFORMATION",
                  style: TextStyles.headingBoldMedium.copyWith(
                    color: context.extraColors.text,
                  ),
                ),
              ),
              IconButton(
                onPressed: isVisitStarted ? onAddVisit : null,
                icon: Icon(
                  Icons.add_circle,
                  color: isVisitStarted
                      ? context.extraColors.success
                      : context.extraColors.borderColor,
                  size: 32,
                ),
                tooltip: 'Add Additional Visit',
              ),
            ],
          ),
        ),
        12.vh,

        // List of Additional Visit Cards
        ...additionalVisits.asMap().entries.map((entry) {
          final index = entry.key;
          final visitEntry = entry.value;
          final showCollector = visitEntry.visitType?.haveMoney ?? false;

          return Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Container(
              padding: 16.allPadding,
              decoration: BoxDecoration(
                border: Border.all(
                  color: context.extraColors.borderColor,
                  width: 2,
                ),
                borderRadius: 12.radius,
                color: context.colors.surface,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "Additional Visit #${index + 1}",
                          style: TextStyles.headingBoldMedium.copyWith(
                            color: context.extraColors.text,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => onDeleteVisit(visitEntry.id),
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                          size: 24,
                        ),
                        tooltip: 'Delete',
                      ),
                    ],
                  ),
                  12.vh,

                  // Visit Type Dropdown
                  DropdownCustomer<VisitTypeItem>(
                    value: visitEntry.visitType,
                    items: visitTypes
                        .map(
                          (type) => DropdownMenuItem<VisitTypeItem>(
                            value: type,
                            child: Text(type.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => onVisitTypeChanged(visitEntry, value),
                    validator: (_) => null,
                    labelText:
                        visitEntry.visitType?.name ?? "Select Visit Type",
                    label: "Additional Visit Type *",
                    enabled: true,
                  ),
                  12.vh,

                  // Collector Field (Conditional)
                  if (showCollector) ...[
                    TextFieldCustomer(
                      controller: visitEntry.collectorController,
                      labelText: "",
                      label: "${context.tr("collector")} (تحصيل)",
                      validator: (value) => null,
                      enabled: true,
                      keyboardType: TextInputType.number,
                    ),
                    12.vh,
                  ],

                  // Visit Attachment
                  AttachmentWidget(
                    label: context.tr("visit_attachment"),
                    attachments: visitEntry.attachments,
                    onAttachmentsChanged: (files) =>
                        onAttachmentsChanged(visitEntry, files),
                  ),
                ],
              ),
            ),
          );
        }),

        // Add Button at Bottom
        if (additionalVisits.isNotEmpty) ...[
          ButtonCustomer(
            onPressed: isVisitStarted ? onAddVisit : null,
            text: "➕ Add Additional Visit",
            backgroundColor: isVisitStarted
                ? context.extraColors.success
                : context.extraColors.borderColor,
          ),
          12.vh,
        ],
      ],
    );
  }
}
