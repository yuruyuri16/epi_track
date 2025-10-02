import 'package:formz/formz.dart';

///
enum EmailValidationError {
  /// Email is empty
  empty,

  /// Email is invalid
  invalid,
}

/// {@template email}
/// Email input field validation.
/// {@endtemplate}
class Email extends FormzInput<String, EmailValidationError> {
  ///
  const Email.pure() : super.pure('');

  ///
  const Email.dirty([super.value = '']) : super.dirty();

  static final _regExp = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  ///
  @override
  EmailValidationError? validator(String value) {
    return value.isEmpty
        ? EmailValidationError.empty
        : _regExp.hasMatch(value)
        ? null
        : EmailValidationError.invalid;
  }
}
