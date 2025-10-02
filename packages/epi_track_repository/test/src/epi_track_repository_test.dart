import 'package:epi_track_client/epi_track_client.dart';
import 'package:epi_track_repository/epi_track_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockEpiTrackClient extends Mock implements EpiTrackClient {}

void main() {
  group('EpiTrackRepository', () {
    late EpiTrackClient epiTrackClient;
    late EpiTrackRepository epiTrackRepository;

    setUp(() {
      epiTrackClient = MockEpiTrackClient();
      epiTrackRepository = EpiTrackRepository(client: epiTrackClient);
    });

    test('can be instantiated', () {
      expect(epiTrackRepository, isNotNull);
    });
  });
}
