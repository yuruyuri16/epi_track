import 'dart:async';

import 'package:epi_track/app/app.dart';
import 'package:flutter/foundation.dart';

/// {@template go_router_refresh_stream}
/// Class that converts a [Stream] into a [Listenable].
/// {@endtemplate}
class GoRouterRefreshStream extends ValueNotifier<AppStatus?> {
  /// Creates a [GoRouterRefreshStream].
  ///
  /// Every time the `stream` receives a change in the status,
  /// the GoRouter will `notifyListeners`.
  /// {@macro go_router_refresh_stream}
  GoRouterRefreshStream(Stream<AppState> stream) : super(null) {
    _subscription = stream.asBroadcastStream().listen(
      (state) => value = state.status,
    );
  }

  /// The subscription to the stream.
  late final StreamSubscription<AppState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
