// Not required for test files
// ignore_for_file: prefer_const_constructors
import 'package:authentication_client/authentication_client.dart';
import 'package:authentication_repository/authentication_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class MockAuthenticationClient extends Mock implements AuthenticationClient {}

void main() {
  group('AuthenticationRepository', () {
    late AuthenticationClient authenticationClient;
    late AuthenticationRepository authenticationRepository;

    setUp(() {
      authenticationClient = MockAuthenticationClient();
      authenticationRepository = AuthenticationRepository(
        authenticationClient: authenticationClient,
      );
    });

    test('can be instantiated', () {
      expect(authenticationRepository, isNotNull);
    });
  });
}
