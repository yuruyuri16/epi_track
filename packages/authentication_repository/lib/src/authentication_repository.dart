import 'package:authentication_client/authentication_client.dart';
import 'package:authentication_repository/authentication_repository.dart';

extension on AuthenticationUserDto {
  AuthenticationUser get toUser => AuthenticationUser(id: id);
}

/// {@template authentication_repository}
/// Authentication repository.
/// {@endtemplate}
class AuthenticationRepository {
  /// {@macro authentication_repository}
  const AuthenticationRepository({
    required AuthenticationClient authenticationClient,
  }) : _authenticationClient = authenticationClient;

  final AuthenticationClient _authenticationClient;

  /// Stream of the currently authenticated user.
  Stream<AuthenticationUser?> get user =>
      _authenticationClient.user.map(_convertToUser);

  AuthenticationUser? _convertToUser(AuthenticationUserDto? user) =>
      user?.toUser;

  /// Signs in a user with the provided [email] and [password].
  ///
  /// Throws:
  /// * [SignInWithEmailAndPasswordFailure] if sign in fails.
  Future<void> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      await _authenticationClient.signInWithEmailAndPassword(email, password);
    } on SignInWithEmailAndPasswordFailure {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        SignInWithEmailAndPasswordFailure(error),
        stackTrace,
      );
    }
  }

  /// Signs out the currently authenticated user.
  ///
  /// Throws:
  /// * [SignOutFailure] if sign out fails.
  Future<void> signOut() async {
    try {
      await _authenticationClient.signOut();
    } on SignOutFailure {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(SignOutFailure(error), stackTrace);
    }
  }
}
