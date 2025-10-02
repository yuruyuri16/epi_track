import 'package:authentication_client/authentication_client.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_authentication_client/firebase_authentication_client.dart';

/// {@template firebase_authentication_client}
/// A Very Good Project created by Very Good CLI.
/// {@endtemplate}
class FirebaseAuthenticationClient implements AuthenticationClient {
  /// {@macro firebase_authentication_client}
  const FirebaseAuthenticationClient({
    required FirebaseAuth auth,
  }) : _auth = auth;

  final FirebaseAuth _auth;

  @override
  Stream<AuthenticationUserDto?> get user =>
      _auth.authStateChanges().map(_convertToAuthUser);

  AuthenticationUserDto? _convertToAuthUser(User? firebaseUser) =>
      firebaseUser.toAuthenticationUserDto;

  @override
  Future<void> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (error, stackTrace) {
      Error.throwWithStackTrace(
        SignInWithEmailAndPasswordFailure(error),
        stackTrace,
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } on FirebaseAuthException catch (error, stackTrace) {
      Error.throwWithStackTrace(
        SignOutFailure(error),
        stackTrace,
      );
    }
  }
}
