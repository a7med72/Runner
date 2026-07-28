import 'package:flutter/material.dart';
import 'package:runnerapp/core/Thems/Spacing/spacing_extension.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';
import 'package:runnerapp/core/Thems/Typography/styles.dart';

class TextFieldCustomer extends StatelessWidget {
  final TextEditingController? controller;
  final String? label;
  final String? labelText;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final String? hintText;
  final TextStyle? hintStyle;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? obscureText;
  final bool? enabled;
  final TextInputType? keyboardType;
  final Function(String?) validator;

  const TextFieldCustomer({
    super.key,
    this.controller,
    this.label,
    this.labelText,
    this.focusedBorder,
    this.enabledBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.hintText,
    this.hintStyle,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText,
    this.enabled,
    required this.validator,
     this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final isDisabled = enabled == false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Padding(
            padding: const EdgeInsets.only(right: 8.0, left: 8),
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
        TextFormField(
          controller: controller,
          enabled: enabled,
          keyboardType: keyboardType ,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: 10.radius),
            labelText: labelText ?? "",
            labelStyle: TextStyles.bodyRegularLarg.copyWith(
              color: isDisabled
                  ? context.extraColors.borderColor
                  : context.extraColors.text,
            ),
            isDense: true,
            contentPadding: 12.horizontalPadding + 13.verticalPadding,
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
              borderSide: BorderSide(
                color: context.extraColors.borderColor,
                width: 1,
              ),
            ),
            errorBorder:
                errorBorder ??
                OutlineInputBorder(
                  borderRadius: 10.radius,
                  borderSide: BorderSide(color: color.error, width: 1),
                ),
            focusedErrorBorder:
                focusedErrorBorder ??
                OutlineInputBorder(
                  borderSide: BorderSide(color: color.error, width: 2),
                ),
            hintText: hintText ?? "",
            hintStyle:
                hintStyle ??
                TextStyles.bodyRegularLarg.copyWith(
                  color: isDisabled
                      ? context.extraColors.borderColor
                      : context.extraColors.text,
                ),
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            fillColor: isDisabled
                ? context.extraColors.borderColor.withValues(alpha: 0.1)
                : context.colors.surface,
            filled: true,
          ),
          obscureText: obscureText ?? false,
          style: TextStyles.bodyRegularLarg.copyWith(
            color: isDisabled
                ? context.extraColors.borderColor
                : context.extraColors.text,
          ),
          validator: (value) {
            return validator(value);
          },
        ),
      ],
    );
  }
}
