import 'package:epi_track_client/epi_track_client.dart';

/// {@template epi_track_repository}
/// A Very Good Project created by Very Good CLI.
/// {@endtemplate}
class EpiTrackRepository {
  /// {@macro epi_track_repository}
  const EpiTrackRepository({
    required EpiTrackClient client,
  }) : _client = client;

  final EpiTrackClient _client;

  ///
  Future<void> sendReport({
    required String condition,
    required String regionCode,
    required double latitude,
    required double longitude,
  }) async {
    try {
      await _client.sendReport(
        condition: condition,
        regionCode: regionCode,
        latitude: latitude,
        longitude: longitude,
      );
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
