import 'dart:async';
import 'dart:developer';

import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:epi_track/firebase_options.dart';
import 'package:epi_track_client/epi_track_client.dart';
import 'package:epi_track_repository/epi_track_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_authentication_client/firebase_authentication_client.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:geolocator_client/geolocator_client.dart';
import 'package:geolocator_repository/geolocator_repository.dart';
import 'package:user_repository/user_repository.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(
  FutureOr<Widget> Function(
    AuthenticationRepository authenticationRepository,
    EpiTrackRepository epiTrackRepository,
    GeolocatorRepository geolocatorRepository,
    UserRepository userRepository,
  )
  builder,
) async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  Bloc.observer = const AppBlocObserver();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseFunctions.instance.useFunctionsEmulator('localhost', 5001);

  // Add cross-flavor configuration here

  final auth = FirebaseAuth.instance;
  final functions = FirebaseFunctions.instance;
  final firestore = FirebaseFirestore.instance;

  final authenticationClient = FirebaseAuthenticationClient(
    auth: auth,
  );
  final authenticationRepository = AuthenticationRepository(
    authenticationClient: authenticationClient,
  );

  const geolocatorClient = GeolocatorClient();
  const geolocatorRepository = GeolocatorRepository(
    geolocatorClient: geolocatorClient,
  );

  final userRepository = UserRepository(firestore: firestore);

  final epiTrackClient = EpiTrackClient(functions: functions);
  final epiTrackRepository = EpiTrackRepository(client: epiTrackClient);

  runApp(
    await builder(
      authenticationRepository,
      epiTrackRepository,
      geolocatorRepository,
      userRepository,
    ),
  );
}
