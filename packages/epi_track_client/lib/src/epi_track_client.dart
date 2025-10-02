import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';

/// {@template epi_track_client}
/// A client for the EpiTrack API.
/// {@endtemplate}
class EpiTrackClient {
  /// {@macro epi_track_client}
  const EpiTrackClient({
    required FirebaseFunctions functions,
  }) : _functions = functions;

  final FirebaseFunctions _functions;

  ///
  Future<void> sendReport({
    required String condition,
    required String regionCode,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final callable = _functions.httpsCallableFromUrl(
        'https://southamerica-east1-epi-track.cloudfunctions.net/ingestCase',
      );
      final parameters = {
        'event_id': '123',
        'event_time_utc': DateTime.now().toUtc().toString(),
        'lat': latitude.toString(),
        'lng': longitude.toString(),
        'condition': condition,
        'region_code': regionCode,
      };
      final result = await callable.call(parameters);
      debugPrint(result.toString());
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
