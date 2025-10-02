// Not required for test files
// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator_client/geolocator_client.dart';

void main() {
  group('GeolocatorClient', () {
    test('can be instantiated', () {
      expect(GeolocatorClient(), isNotNull);
    });
  });
}
