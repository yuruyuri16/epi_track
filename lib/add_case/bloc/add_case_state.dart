part of 'add_case_bloc.dart';

enum AddCaseStatus {
  initial,
  loading,
  success,
  failure,
}

@freezed
abstract class AddCaseState with _$AddCaseState {
  const factory AddCaseState({
    @Default('') String condition,
    @Default('') String regionCode,
    @Default(0.0) double latitude,
    @Default(0.0) double longitude,
    @Default(AddCaseStatus.initial) AddCaseStatus status,
    @Default(null) String? error,
  }) = _AddCaseState;
}
