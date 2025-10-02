import 'package:flutter/material.dart';
import 'package:form_inputs/form_inputs.dart';

extension PasswordValidationErrorX on PasswordValidationError? {
  String? errorText(BuildContext context) => switch (this) {
    PasswordValidationError.empty => 'Password is required',
    PasswordValidationError.invalid => 'Password is invalid',
    null => null,
  };
}
