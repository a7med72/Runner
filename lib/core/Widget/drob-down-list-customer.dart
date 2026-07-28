import 'package:flutter/material.dart';
import 'package:runnerapp/core/Thems/Spacing/spacing_extension.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';
import 'package:runnerapp/core/Thems/Typography/styles.dart';

class DropdownCustomer<T> extends StatelessWidget {
  final String? label;
  final String? labelText;
  final String? hintText;

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  final String? Function(T?)? validator;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final bool enabled;

  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;

  const DropdownCustomer({
    super.key,
    this.label,
    this.labelText,
    this.hintText,
    required this.items,
    required this.value,
    required this.onChanged,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    this.focusedBorder,
    this.enabledBorder,
    this.errorBorder,
    this.focusedErrorBorder,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final isDisabled = !enabled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              label!,
              style: TextStyles.bodyRegularSmall.copyWith(
                color: isDisabled
                    ? context.extraColors.borderColor
                    : context.extraColors.text,
              ),
            ),
          ),
          const SizedBox(height: 6),
        ],
        DropdownButtonFormField<T>(
          initialValue: value,
          items: items,
          onChanged: enabled ? onChanged : null,
          validator: validator,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: 10.radius),
            labelText: labelText,
            labelStyle: TextStyles.bodyRegularLarg.copyWith(
              color: isDisabled
                  ? context.extraColors.borderColor
                  : context.extraColors.text,
            ),
            hintText: hintText,
            hintStyle: TextStyles.bodyRegularLarg.copyWith(
              color: isDisabled
                  ? context.extraColors.borderColor
                  : context.extraColors.text,
            ),
            isDense: true,
            contentPadding: 12.horizontalPadding + 13.verticalPadding,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            fillColor: isDisabled
                ? context.extraColors.borderColor.withValues(alpha: 0.1)
                : context.colors.surface,
            filled: true,
            focusedBorder:
                focusedBorder ??
                OutlineInputBorder(
                  borderRadius: 10.radius,
                  borderSide: BorderSide(color: color.primary, width: 2),
                ),
            enabledBorder:
                enabledBorder ??
                OutlineInputBorder(
                  borderRadius: 10.radius,
                  borderSide: BorderSide(
                    color: context.extraColors.borderColor,
                    width: 1,
                  ),
                ),
            disabledBorder: OutlineInputBorder(
              borderRadius: 10.radius,
              borderSide: BorderSide(color: context.extraColors.borderColor),
            ),
            errorBorder:
                errorBorder ??
                OutlineInputBorder(
                  borderRadius: 10.radius,
                  borderSide: BorderSide(color: color.error),
                ),
            focusedErrorBorder:
                focusedErrorBorder ??
                OutlineInputBorder(
                  borderRadius: 10.radius,
                  borderSide: BorderSide(color: color.error, width: 2),
                ),
          ),
          style: TextStyles.bodyRegularLarg.copyWith(
            color: isDisabled
                ? context.extraColors.borderColor
                : context.extraColors.text,
          ),
          dropdownColor: context.colors.surface,
          iconEnabledColor: context.extraColors.text,
        ),
      ],
    );
  }
}
