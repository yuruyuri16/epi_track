// Not required for test files
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';
import 'package:user_repository/user_repository.dart';

class MockFirebaseFirestore extends Mock implements FirebaseFirestore {}

void main() {
  group('UserRepository', () {
    late UserRepository userRepository;
    late FirebaseFirestore mockFirebaseFirestore;

    setUp(() {
      mockFirebaseFirestore = MockFirebaseFirestore();
      userRepository = UserRepository(firestore: mockFirebaseFirestore);
    });

    test('can be instantiated', () {
      expect(userRepository, isNotNull);
    });
  });
}
