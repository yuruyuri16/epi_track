// Not required for test files
// ignore_for_file: prefer_const_constructors
import 'package:authentication_client/authentication_client.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class FakeAuthenticationClient extends Fake implements AuthenticationClient {}

void main() {
  test('AuthenticationClient can be implemented', () {
    expect(FakeAuthenticationClient.new, returnsNormally);
  });

  test('exports SignInWithEmailAndPasswordFailure', () {
    expect(() => SignInWithEmailAndPasswordFailure(''), returnsNormally);
  });
}
