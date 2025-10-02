part of 'app_bloc.dart';

@freezed
abstract class AppEvent with _$AppEvent {
  const factory AppEvent.started() = _Started;

  const factory AppEvent.userDataRequested(String userId) = _UserDataRequested;

  const factory AppEvent.logOutRequested() = _LogOutRequested;
}
