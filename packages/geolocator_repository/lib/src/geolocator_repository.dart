import 'package:geolocator_client/geolocator_client.dart';

/// {@template geolocator_repository}
/// A Very Good Project created by Very Good CLI.
/// {@endtemplate}
class GeolocatorRepository {
  /// {@macro geolocator_repository}
  const GeolocatorRepository({
    required GeolocatorClient geolocatorClient,
  }) : _geolocatorClient = geolocatorClient;

  final GeolocatorClient _geolocatorClient;

  /// Determines the current position of the device.
  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    try {
      serviceEnabled = await _geolocatorClient.isLocationServiceEnabled();
      if (!serviceEnabled) throw Exception('Location service is disabled.');

      permission = await _geolocatorClient.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await _geolocatorClient.requestPermission();
        if (permission == LocationPermission.denied) {
          // Permissions are denied, next time you could try
          // requesting permissions again (this is also where
          // Android's shouldShowRequestPermissionRationale
          // returned true. According to Android guidelines
          // your App should show an explanatory UI now.
          throw Exception('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // Permissions are denied forever, handle appropriately.
        throw Exception(
          '''Location permissions are permanently denied, we cannot request permissions.''',
        );
      }

      // When we reach here, permissions are granted and we can
      // continue accessing the position of the device.
      return await _geolocatorClient.getCurrentPosition();
    } catch (error) {
      rethrow;
    }
  }
}
