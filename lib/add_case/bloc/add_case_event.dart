part of 'add_case_bloc.dart';

@freezed
abstract class AddCaseEvent with _$AddCaseEvent {
  const factory AddCaseEvent.started() = _Started;

  const factory AddCaseEvent.conditionChanged(String condition) =
      _ConditionChanged;

  const factory AddCaseEvent.regionCodeChanged(String regionCode) =
      _RegionCodeChanged;

  const factory AddCaseEvent.latitudeChanged(double latitude) =
      _LatitudeChanged;

  const factory AddCaseEvent.longitudeChanged(double longitude) =
      _LongitudeChanged;

  const factory AddCaseEvent.submit() = _Submit;
}
