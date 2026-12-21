import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/use_cases/login_use_case.dart';
import '../../../domain/use_cases/sign_in_with_provider_use_case.dart';
import '../../../domain/validators/auth_validators.dart';
import 'login_event.dart';
import 'login_state.dart';

/// Coordinates login form validation, credential sign-in, and social sign-in.
@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc(this._login, this._signInWithProvider) : super(const LoginState()) {
    on<LoginIdentifierChanged>(_onIdentifierChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginPasswordVisibilityToggled>(_onVisibilityToggled);
    on<LoginSubmitted>(_onSubmitted, transformer: droppable());
    on<LoginProviderPressed>(_onProviderPressed, transformer: droppable());
  }

  final LoginUseCase _login;
  final SignInWithProviderUseCase _signInWithProvider;

  void _onIdentifierChanged(
    LoginIdentifierChanged event,
    Emitter<LoginState> emit,
  ) {
    emit(
      state.copyWith(
        identifier: event.identifier,
        status: LoginStatus.initial,
        clearIdentifierError: true,
        clearFailure: true,
      ),
    );
  }

  void _onPasswordChanged(
    LoginPasswordChanged event,
    Emitter<LoginState> emit,
  ) {
    emit(
      state.copyWith(
        password: event.password,
        status: LoginStatus.initial,
        clearPasswordError: true,
        clearFailure: true,
      ),
    );
  }

  void _onVisibilityToggled(
    LoginPasswordVisibilityToggled event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    if (state.isSubmitting) {
      return;
    }

    final identifierError = AuthValidators.identifier(state.identifier);
    final passwordError = AuthValidators.loginPassword(state.password);
    if (identifierError != null || passwordError != null) {
      emit(
        state.copyWith(
          status: LoginStatus.initial,
          identifierError: identifierError,
          passwordError: passwordError,
          clearIdentifierError: identifierError == null,
          clearPasswordError: passwordError == null,
          clearFailure: true,
        ),
      );
      return;
    }

    emit(state.copyWith(status: LoginStatus.submitting, clearFailure: true));
    final result = await _login(
      identifier: state.identifier.trim(),
      password: state.password,
    );
    result.fold(
      onFailure: (failure) {
        emit(state.copyWith(status: LoginStatus.failure, failure: failure));
      },
      onSuccess: (_) {
        emit(state.copyWith(status: LoginStatus.success, clearFailure: true));
      },
    );
  }

  Future<void> _onProviderPressed(
    LoginProviderPressed event,
    Emitter<LoginState> emit,
  ) async {
    if (state.isSubmitting) {
      return;
    }
    emit(state.copyWith(status: LoginStatus.submitting, clearFailure: true));
    final result = await _signInWithProvider(event.provider);
    result.fold(
      onFailure: (failure) {
        emit(state.copyWith(status: LoginStatus.failure, failure: failure));
      },
      onSuccess: (_) {
        emit(state.copyWith(status: LoginStatus.success, clearFailure: true));
      },
    );
  }
}
