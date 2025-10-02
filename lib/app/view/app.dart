import 'package:app_ui/app_ui.dart';
import 'package:authentication_repository/authentication_repository.dart';
import 'package:epi_track/app/app.dart';
import 'package:epi_track/l10n/l10n.dart';
import 'package:epi_track_repository/epi_track_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator_repository/geolocator_repository.dart';
import 'package:user_repository/user_repository.dart';

class App extends StatelessWidget {
  const App({
    required AuthenticationRepository authenticationRepository,
    required GeolocatorRepository geolocatorRepository,
    required UserRepository userRepository,
    required EpiTrackRepository epiTrackRepository,
    super.key,
  }) : _authenticationRepository = authenticationRepository,
       _geolocatorRepository = geolocatorRepository,
       _userRepository = userRepository,
       _epiTrackRepository = epiTrackRepository;

  final AuthenticationRepository _authenticationRepository;
  final GeolocatorRepository _geolocatorRepository;
  final UserRepository _userRepository;
  final EpiTrackRepository _epiTrackRepository;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: _authenticationRepository),
        RepositoryProvider.value(value: _geolocatorRepository),
        RepositoryProvider.value(value: _userRepository),
        RepositoryProvider.value(value: _epiTrackRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AppBloc(
              authenticationRepository: _authenticationRepository,
              userRepository: _userRepository,
            )..add(const AppEvent.started()),
          ),
        ],
        child: const AppView(),
      ),
    );
  }
}

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  late final AppTheme _appTheme;
  late final AppRouter _router;

  @override
  void initState() {
    super.initState();
    final appBloc = context.read<AppBloc>();
    _appTheme = const AppTheme();
    _router = AppRouter(appBloc: appBloc);
  }

  @override
  void dispose() {
    _router.config.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router.config,
      theme: _appTheme.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
