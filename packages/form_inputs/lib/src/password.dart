import 'package:formz/formz.dart';

/// Password validation errors.
enum PasswordValidationError {
  /// Password is empty
  empty,

  /// Password is invalid
  invalid,
}

/// {@template password}
/// Password input field validation.
/// {@endtemplate}
class Password extends FormzInput<String, PasswordValidationError> {
  /// Default constructor for unmodified state
  const Password.pure() : super.pure('');

  /// Modified constructor to accept a value
  const Password.dirty([super.value = '']) : super.dirty();

  static final _regExp = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  @override
  PasswordValidationError? validator(String value) {
    return value.isEmpty
        ? PasswordValidationError.empty
        : _regExp.hasMatch(value)
        ? null
        : PasswordValidationError.invalid;
  }
}
