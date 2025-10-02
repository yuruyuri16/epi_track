import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// {@template app_text_field}
/// A text field component based on material [TextFormField] widget with a
/// fixed, left-aligned label text displayed above the text field.
/// {@endtemplate}
class AppTextField extends StatelessWidget {
  /// {@macro app_text_field}
  const AppTextField({
    super.key,
    this.initialValue,
    this.autofillHints,
    this.controller,
    this.autofocus = false,
    this.onChanged,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly = false,
    this.autocorrect = true,
    this.errorText,
    this.keyboardType,
    this.inputFormatters,
    this.textInputAction,
    this.obscureText = false,
    this.enabled,
  });

  /// The initial value of the text field.
  final String? initialValue;

  /// The autofill hints for the text field.
  final Iterable<String>? autofillHints;

  /// The controller for the text field.
  final TextEditingController? controller;

  /// Whether this text field should focus itself if nothing else is already
  /// focused.
  final bool autofocus;

  /// The callback to be called when the text field's value changes.
  final ValueChanged<String>? onChanged;

  /// The hint text displayed in the text field when it is empty.
  final String? hintText;

  /// The label text displayed above the text field.
  final String? labelText;

  /// The prefix icon displayed in the text field.
  final Widget? prefixIcon;

  /// The suffix icon displayed in the text field.
  final Widget? suffixIcon;

  /// Whether the text field is read-only.
  final bool readOnly;

  /// Whether the text field autocorrects.
  final bool autocorrect;

  /// The error text displayed in the text field when it is invalid.
  final String? errorText;

  /// The keyboard type of the text field.
  final TextInputType? keyboardType;

  /// The input formatters for the text field.
  final List<TextInputFormatter>? inputFormatters;

  /// The text input action for the text field.
  final TextInputAction? textInputAction;

  /// Whether the text field is obscure.
  final bool obscureText;

  /// Whether the text field is enabled.
  final bool? enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      controller: controller,
      initialValue: initialValue,
      autofillHints: autofillHints,
      autofocus: autofocus,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        errorText: errorText,
      ),
      readOnly: readOnly,
      autocorrect: autocorrect,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
      obscureText: obscureText,
    );
  }
}
