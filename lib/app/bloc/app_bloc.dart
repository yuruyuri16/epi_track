import 'dart:async';

import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:user_repository/user_repository.dart';

part 'app_event.dart';
part 'app_state.dart';
part 'app_bloc.freezed.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc({
    required AuthenticationRepository authenticationRepository,
    required UserRepository userRepository,
  }) : _authenticationRepository = authenticationRepository,
       _userRepository = userRepository,
       super(const AppState()) {
    on<_Started>(_onStarted);
    on<_UserDataRequested>(_onUserDataRequested);
    on<_LogOutRequested>(_onLogOutRequested);
  }

  final AuthenticationRepository _authenticationRepository;
  final UserRepository _userRepository;

  Future<void> _onStarted(_Started event, Emitter<AppState> emit) async {
    await emit.onEach(
      _authenticationRepository.user,
      onData: (authenticationUser) {
        print('AppBloc: authenticationUser: $authenticationUser');
        return switch (authenticationUser) {
          final user? => add(_UserDataRequested(user.id)),
          null => emit(
            state.copyWith(
              status: AppStatus.unauthenticated,
              user: User.anonymous,
            ),
          ),
        };
      },
    );
  }

  Future<void> _onUserDataRequested(
    _UserDataRequested event,
    Emitter<AppState> emit,
  ) async {
    try {
      emit(state.copyWith(status: AppStatus.fetchingUser));
      print('fetching user: ${event.userId}');
      final user = await _userRepository.getUserById(event.userId);
      print('fetched user: $user');
      if (user == null) {
        return emit(
          state.copyWith(status: AppStatus.failure, user: User.anonymous),
        );
      }
      emit(state.copyWith(status: AppStatus.authenticated, user: user));
    } on Exception catch (error, stackTrace) {
      emit(state.copyWith(status: AppStatus.failure));
      addError(error, stackTrace);
    }
  }

  void _onLogOutRequested(_LogOutRequested event, Emitter<AppState> emit) {
    unawaited(_authenticationRepository.signOut());
  }
}
