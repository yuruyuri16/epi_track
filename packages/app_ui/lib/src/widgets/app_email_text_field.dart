import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// {@template app_email_text_field}
/// An email text field component based on material [TextFormField] widget.
/// {@endtemplate}
class AppEmailTextField extends StatelessWidget {
  /// {@macro app_email_text_field}
  const AppEmailTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.onChanged,
    this.readOnly = false,
    this.labelText,
    this.errorText,
    this.inputFormatters,
    this.textInputAction,
  });

  /// The initial value of the text field.
  final String? initialValue;

  /// The controller for the text field.
  final TextEditingController? controller;

  /// The callback to be called when the text field's value changes.
  final ValueChanged<String>? onChanged;

  ///
  final bool readOnly;

  ///
  final String? labelText;

  ///
  final String? errorText;

  ///
  final List<TextInputFormatter>? inputFormatters;

  ///
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      autofillHints: const [AutofillHints.email],
      initialValue: initialValue,
      onChanged: onChanged,
      autocorrect: false,
      readOnly: readOnly,
      prefixIcon: const Icon(Icons.email_outlined),
      labelText: labelText,
      errorText: errorText,
      keyboardType: TextInputType.emailAddress,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
    );
  }
}
