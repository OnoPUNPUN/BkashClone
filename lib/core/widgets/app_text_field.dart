import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.controller,
    required this.label,
    this.hint,
    this.keyboardType,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.compact = false,
    this.readOnly = false,
    this.obscureText = false,
    this.autofocus = false,
    this.suffixIcon,
    this.suffixIconConstraints,
    this.textStyle,
    this.labelStyle,
    this.hintStyle,
    this.validator,
    this.onChanged,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final bool compact;
  final bool readOnly;
  final bool obscureText;
  final bool autofocus;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization,
      readOnly: readOnly,
      obscureText: obscureText,
      autofocus: autofocus,
      validator: validator,
      onChanged: onChanged,
      style:
          textStyle ??
          TextStyle(
            fontSize: compact ? 11 : 14,
            color: AppColors.textPrimary,
          ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle:
            labelStyle ??
            TextStyle(
              fontSize: compact ? 8 : 14,
              color: AppColors.textSecondary,
            ),
        hintStyle:
            hintStyle ??
            TextStyle(
              fontSize: compact ? 8 : 14,
              color: AppColors.textHint,
            ),
        suffixIcon: suffixIcon,
        suffixIconConstraints: suffixIconConstraints,
        isDense: true,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.symmetric(vertical: compact ? 2 : 10),
        border: const UnderlineInputBorder(),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.divider),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}
