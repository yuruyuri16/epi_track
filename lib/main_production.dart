import 'package:epi_track/app/app.dart';
import 'package:epi_track/bootstrap.dart';

void main() {
  bootstrap(
    (
      authenticationRepository,
      epiTrackRepository,
      geolocatorRepository,
      userRepository,
    ) => App(
      authenticationRepository: authenticationRepository,
      epiTrackRepository: epiTrackRepository,
      geolocatorRepository: geolocatorRepository,
      userRepository: userRepository,
    ),
  );
}
