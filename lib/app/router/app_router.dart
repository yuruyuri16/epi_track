import 'package:epi_track/add_case/add_case.dart';
import 'package:epi_track/app/app.dart';
import 'package:epi_track/home/home.dart';
import 'package:epi_track/sign_in/sign_in.dart';
import 'package:epi_track/splash/splash.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter({
    required AppBloc appBloc,
  }) {
    _router = _routes(appBloc);
  }

  late GoRouter _router;

  GoRouter get config => _router;

  GoRouter _routes(AppBloc appBloc) {
    return GoRouter(
      debugLogDiagnostics: kDebugMode,
      // initialLocation: SplashPage.path,
      refreshListenable: GoRouterRefreshStream(appBloc.stream),
      routes: [
        AppRoute(
          path: SplashPage.path,
          name: SplashPage.name,
          builder: SplashPage.pageBuilder,
          status: AppStatus.unauthenticated,
        ),
        AppRoute(
          path: HomePage.path,
          name: HomePage.name,
          builder: HomePage.pageBuilder,
          routes: [
            AppRoute(
              path: AddCasePage.path,
              name: AddCasePage.name,
              builder: AddCasePage.pageBuilder,
            ),
          ],
        ),
        AppRoute(
          path: SignInPage.path,
          name: SignInPage.name,
          builder: SignInPage.pageBuilder,
          status: AppStatus.unauthenticated,
        ),
      ],
    );
  }
}
