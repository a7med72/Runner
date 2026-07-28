import 'package:flutter/material.dart';
import '../../../../../core/Localization/extension_locale.dart';
import '../../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../../core/Widget/text_field_customer.dart';

class AmountCollectionSection extends StatelessWidget {
  final TextEditingController amountCollectedController;
  final TextEditingController additionalNotesController;
  final bool isVisitStarted;

  const AmountCollectionSection({
    super.key,
    required this.amountCollectedController,
    required this.additionalNotesController,
    required this.isVisitStarted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Amount Collected
        TextFieldCustomer(
          controller: amountCollectedController,
          labelText: "",
          label: "Amount Collected *",
          keyboardType: TextInputType.number,
          validator: (value) => null,
          enabled: isVisitStarted,
        ),
        12.vh,

        // Collection Time / Reason
        TextFieldCustomer(
          labelText: "reason-notcollctor",
          label: "not-Collection",
          validator: (value) => null,
        ),
        12.vh,

        // Additional Notes
        TextFieldCustomer(
          controller: additionalNotesController,
          labelText: "",
          label: context.tr("additional_comment"),
          validator: (value) => null,
          enabled: isVisitStarted,
        ),
      ],
    );
  }
}
