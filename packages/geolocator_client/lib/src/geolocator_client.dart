import 'package:geolocator/geolocator.dart';

/// {@template geolocator_exception}
/// Exception thrown by [GeolocatorClient].
/// {@endtemplate}
abstract interface class GeolocatorException implements Exception {
  GeolocatorException(this.error);

  /// The error which was caught.
  final Object error;
}

/// {@template get_current_position_failed_exception}
/// Exception thrown when [GeolocatorClient.getCurrentPosition] fails.
/// {@endtemplate}
final class GetCurrentPositionFailedException extends GeolocatorException {
  /// {@macro get_current_position_failed_exception}
  GetCurrentPositionFailedException(super.error);
}

/// {@template check_permission_failed_exception}
/// Exception thrown when [GeolocatorClient.checkPermission] fails.
/// {@endtemplate}
final class CheckPermissionFailedException extends GeolocatorException {
  /// {@macro check_permission_failed_exception}
  CheckPermissionFailedException(super.error);
}

/// {@template request_permission_failed_exception}
/// Exception thrown when [GeolocatorClient.requestPermission] fails.
/// {@endtemplate}
final class RequestPermissionFailedException extends GeolocatorException {
  /// {@macro request_permission_failed_exception}
  RequestPermissionFailedException(super.error);
}

/// {@template is_location_service_enabled_failed_exception}
/// Exception thrown when [GeolocatorClient.isLocationServiceEnabled] fails.
/// {@endtemplate}
final class IsLocationServiceEnabledFailedException
    extends GeolocatorException {
  /// {@macro is_location_service_enabled_failed_exception}
  IsLocationServiceEnabledFailedException(super.error);
}

/// {@template geolocator_client}
/// A Very Good Project created by Very Good CLI.
/// {@endtemplate}
class GeolocatorClient {
  /// {@macro geolocator_client}
  const GeolocatorClient();

  /// Returns the current position of the device.
  Future<Position> getCurrentPosition() async {
    try {
      return Geolocator.getCurrentPosition();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        GetCurrentPositionFailedException(error),
        stackTrace,
      );
    }
  }

  /// Returns the current permission status of the device.
  Future<LocationPermission> checkPermission() async {
    try {
      return Geolocator.checkPermission();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        CheckPermissionFailedException(error),
        stackTrace,
      );
    }
  }

  /// Requests permission to access the device's location.
  Future<LocationPermission> requestPermission() async {
    try {
      return Geolocator.requestPermission();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        RequestPermissionFailedException(error),
        stackTrace,
      );
    }
  }

  /// Returns true if the location service is enabled.
  Future<bool> isLocationServiceEnabled() async {
    try {
      return Geolocator.isLocationServiceEnabled();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        CheckPermissionFailedException(error),
        stackTrace,
      );
    }
  }
}
