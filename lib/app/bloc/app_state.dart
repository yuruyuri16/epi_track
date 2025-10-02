part of 'app_bloc.dart';

enum AppStatus {
  splash,
  unauthenticated,
  fetchingUser,
  authenticated,
  failure,
}

@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    @Default(AppStatus.splash) AppStatus status,
    @Default(User.anonymous) User user,
  }) = _AppState;
}
