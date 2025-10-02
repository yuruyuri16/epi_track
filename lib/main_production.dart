import 'package:epi_track/app/app.dart';
import 'package:epi_track/bootstrap.dart';

void main() {
  bootstrap(
    (
      authenticationRepository,
      geolocatorRepository,
      userRepository,
      epiTrackRepository,
    ) => App(
      authenticationRepository: authenticationRepository,
      geolocatorRepository: geolocatorRepository,
      userRepository: userRepository,
      epiTrackRepository: epiTrackRepository,
    ),
  );
}
