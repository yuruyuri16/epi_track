import 'package:authentication_client/authentication_client.dart';

/// {@template authentication_client}
/// An authentication client interface.
/// {@endtemplate}
abstract interface class AuthenticationClient {
  /// {@macro authentication_client}
  const AuthenticationClient();

  ///
  Stream<AuthenticationUserDto?> get user;

  /// Sign in with email and password.
  ///
  /// Throws:
  /// * [SignInWithEmailAndPasswordFailure] if the sign in fails.
  Future<void> signInWithEmailAndPassword(String email, String password);

  /// Sign out.
  ///
  /// Throws:
  /// * [SignOutFailure] if the sign out fails.
  Future<void> signOut();
}
