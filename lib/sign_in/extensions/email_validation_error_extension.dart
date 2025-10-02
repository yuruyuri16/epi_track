import 'package:flutter/material.dart';
import 'package:form_inputs/form_inputs.dart';

extension EmailValidationErrorX on EmailValidationError? {
  String? errorText(BuildContext context) => switch (this) {
    EmailValidationError.empty => 'Email is required',
    EmailValidationError.invalid => 'Email is invalid',
    null => null,
  };
}
