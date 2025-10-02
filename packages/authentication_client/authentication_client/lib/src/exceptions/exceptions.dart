/// {@template authentication_exception}
/// An authentication exception.
/// {@endtemplate}
abstract interface class AuthenticationException implements Exception {
  AuthenticationException(this.error);

  /// The error which was caught.
  final Object error;
}

/// {@template sign_in_with_email_and_password_failure}
/// A sign in with email and password failure.
/// {@endtemplate}
final class SignInWithEmailAndPasswordFailure extends AuthenticationException {
  /// {@macro sign_in_with_email_and_password_failure}
  SignInWithEmailAndPasswordFailure(super.error);
}

/// {@template sign_out_failure}
/// A sign out failure.
/// {@endtemplate}
final class SignOutFailure extends AuthenticationException {
  /// {@macro sign_out_failure}
  SignOutFailure(super.error);
}
