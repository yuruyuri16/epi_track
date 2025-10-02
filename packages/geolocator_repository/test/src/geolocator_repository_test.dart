// Not required for test files
// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator_client/geolocator_client.dart';
import 'package:geolocator_repository/geolocator_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockGeolocatorClient extends Mock implements GeolocatorClient {}

void main() {
  group('GeolocatorRepository', () {
    late GeolocatorClient geolocatorClient;
    late GeolocatorRepository geolocatorRepository;

    setUp(() {
      geolocatorClient = MockGeolocatorClient();
      geolocatorRepository = GeolocatorRepository(
        geolocatorClient: geolocatorClient,
      );
    });

    test('can be instantiated', () {
      expect(geolocatorRepository, isNotNull);
    });
  });
}
