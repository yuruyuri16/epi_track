import 'package:bloc/bloc.dart';
import 'package:epi_track_repository/epi_track_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator_repository/geolocator_repository.dart';

part 'add_case_event.dart';
part 'add_case_state.dart';
part 'add_case_bloc.freezed.dart';

class AddCaseBloc extends Bloc<AddCaseEvent, AddCaseState> {
  AddCaseBloc({
    required GeolocatorRepository geolocatorRepository,
    required EpiTrackRepository epiTrackRepository,
  }) : _geolocatorRepository = geolocatorRepository,
       _epiTrackRepository = epiTrackRepository,
       super(const AddCaseState()) {
    on<_Started>(_onStarted);
    on<_ConditionChanged>(_onConditionChanged);
    on<_RegionCodeChanged>(_onRegionCodeChanged);
    on<_Submit>(_onSubmit);
  }

  final GeolocatorRepository _geolocatorRepository;
  final EpiTrackRepository _epiTrackRepository;

  Future<void> _onStarted(
    AddCaseEvent event,
    Emitter<AddCaseState> emit,
  ) async {
    try {
      final position = await _geolocatorRepository.determinePosition();
      final latitude = position.latitude;
      final longitude = position.longitude;
      emit(state.copyWith(latitude: latitude, longitude: longitude));
    } on Exception catch (error, stackTrace) {
      emit(state.copyWith());
      addError(error, stackTrace);
    }
  }

  void _onConditionChanged(
    _ConditionChanged event,
    Emitter<AddCaseState> emit,
  ) {
    emit(state.copyWith(condition: event.condition));
  }

  void _onRegionCodeChanged(
    _RegionCodeChanged event,
    Emitter<AddCaseState> emit,
  ) {
    emit(state.copyWith(regionCode: event.regionCode));
  }

  Future<void> _onSubmit(
    _Submit event,
    Emitter<AddCaseState> emit,
  ) async {
    emit(state.copyWith(status: AddCaseStatus.loading));
    try {
      await _epiTrackRepository.sendReport(
        condition: state.condition,
        regionCode: state.regionCode,
        latitude: state.latitude,
        longitude: state.longitude,
      );
      emit(state.copyWith(status: AddCaseStatus.success));
    } on Exception catch (error, stackTrace) {
      emit(
        state.copyWith(
          error: error.toString(),
          status: AddCaseStatus.failure,
        ),
      );
      addError(error, stackTrace);
    }
  }
}
