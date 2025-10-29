import 'package:cloud_functions/cloud_functions.dart';
import 'package:epi_track_client/epi_track_client.dart';
import 'package:flutter/foundation.dart';

/// A enum of the EpiTrack cloud functions.
enum EpiTrackCloudFunctionName {
  /// The ingest case cloud function.
  ingestCase,
}

/// {@template epi_track_client}
/// A client for the EpiTrack API.
/// {@endtemplate}
class EpiTrackClient {
  /// {@macro epi_track_client}
  const EpiTrackClient({
    required FirebaseFunctions functions,
  }) : _functions = functions;

  final FirebaseFunctions _functions;

  /// Sends a report to the EpiTrack API.
  Future<void> sendReport({
    required String condition,
    required String regionCode,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final callable = _functions.httpsCallable(
        EpiTrackCloudFunctionName.ingestCase.name,
      );
      final parameters = Report(
        condition: condition,
        regionCode: regionCode,
        lat: latitude,
        lng: longitude,
      ).toJson();
      final result = await callable.call<Map<String, dynamic>>(parameters);
      debugPrint(result.data.toString());
    } on FirebaseFunctionsException catch (error, stackTrace) {
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
