import 'package:epi_track/app/app.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRoute extends GoRoute {
  AppRoute({
    required super.path,
    super.name,
    super.builder,
    super.pageBuilder,
    super.parentNavigatorKey,
    // super.redirect,
    super.onExit,
    super.caseSensitive = true,
    super.routes,
    this.status = AppStatus.authenticated,
  });

  final AppStatus status;

  @override
  GoRouterRedirect? get redirect => (context, state) {
    final currentStatus = context.read<AppBloc>().state.status;
    return currentStatus == status ? null : currentStatus.route;
  };
}

extension AppStatusX on AppStatus {
  String? get route => switch (this) {
    AppStatus.splash => '/splash',
    AppStatus.fetchingUser => '/sign-in',
    AppStatus.unauthenticated => '/sign-in',
    AppStatus.authenticated => '/',
    AppStatus.failure => '/sign-in',
  };
}
