// Not required for test files
// ignore_for_file: prefer_const_constructors

import 'package:cloud_functions/cloud_functions.dart';
import 'package:epi_track_client/epi_track_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseFunctions extends Mock implements FirebaseFunctions {}

void main() {
  group('EpiTrackClient', () {
    late FirebaseFunctions functions;
    late EpiTrackClient client;

    setUp(() {
      functions = MockFirebaseFunctions();
      client = EpiTrackClient(functions: functions);
    });

    test('can be instantiated', () {
      expect(client, isNotNull);
    });
  });
}
