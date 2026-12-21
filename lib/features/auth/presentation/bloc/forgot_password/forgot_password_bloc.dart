import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/use_cases/request_password_reset_use_case.dart';
import '../../../domain/use_cases/reset_password_use_case.dart';
import '../../../domain/use_cases/verify_password_reset_code_use_case.dart';
import '../../../domain/validators/auth_validators.dart';
import 'forgot_password_event.dart';
import 'forgot_password_state.dart';

/// Coordinates the four password-recovery steps.
@injectable
class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordBloc(this._requestReset, this._verifyCode, this._resetPassword)
    : super(const ForgotPasswordState()) {
    on<ForgotPasswordIdentifierChanged>(_onIdentifierChanged);
    on<ForgotPasswordCodeChanged>(_onCodeChanged);
    on<ForgotPasswordNewPasswordChanged>(_onPasswordChanged);
    on<ForgotPasswordConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<ForgotPasswordSubmitted>(_onSubmitted, transformer: droppable());
    on<ForgotPasswordBackPressed>(_onBackPressed);
  }

  final RequestPasswordResetUseCase _requestReset;
  final VerifyPasswordResetCodeUseCase _verifyCode;
  final ResetPasswordUseCase _resetPassword;

  void _onIdentifierChanged(
    ForgotPasswordIdentifierChanged event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(
      state.copyWith(
        identifier: event.identifier,
        clearIdentifierError: true,
        clearFailure: true,
      ),
    );
  }

  void _onCodeChanged(
    ForgotPasswordCodeChanged event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(
      state.copyWith(
        code: event.code,
        clearCodeError: true,
        clearFailure: true,
      ),
    );
  }

  void _onPasswordChanged(
    ForgotPasswordNewPasswordChanged event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(
      state.copyWith(
        password: event.password,
        clearPasswordError: true,
        clearFailure: true,
      ),
    );
  }

  void _onConfirmPasswordChanged(
    ForgotPasswordConfirmPasswordChanged event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(
      state.copyWith(
        confirmPassword: event.confirmPassword,
        clearConfirmPasswordError: true,
        clearFailure: true,
      ),
    );
  }

  Future<void> _onSubmitted(
    ForgotPasswordSubmitted event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    if (state.isSubmitting || state.isDone) {
      return;
    }

    switch (state.step) {
      case ForgotPasswordStep.identify:
        await _submitIdentify(emit);
      case ForgotPasswordStep.verify:
        await _submitVerify(emit);
      case ForgotPasswordStep.reset:
        await _submitReset(emit);
      case ForgotPasswordStep.done:
        return;
    }
  }

  void _onBackPressed(
    ForgotPasswordBackPressed event,
    Emitter<ForgotPasswordState> emit,
  ) {
    if (state.isSubmitting) {
      return;
    }
    switch (state.step) {
      case ForgotPasswordStep.identify:
      case ForgotPasswordStep.done:
        return;
      case ForgotPasswordStep.verify:
        emit(
          state.copyWith(
            step: ForgotPasswordStep.identify,
            clearFailure: true,
            clearCodeError: true,
          ),
        );
      case ForgotPasswordStep.reset:
        emit(
          state.copyWith(
            step: ForgotPasswordStep.verify,
            clearFailure: true,
            clearPasswordError: true,
            clearConfirmPasswordError: true,
          ),
        );
    }
  }

  Future<void> _submitIdentify(Emitter<ForgotPasswordState> emit) async {
    final identifierError = AuthValidators.identifier(state.identifier);
    if (identifierError != null) {
      emit(
        state.copyWith(identifierError: identifierError, clearFailure: true),
      );
      return;
    }
    emit(
      state.copyWith(
        status: ForgotPasswordStatus.submitting,
        clearFailure: true,
      ),
    );
    final result = await _requestReset(identifier: state.identifier.trim());
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: ForgotPasswordStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            step: ForgotPasswordStep.verify,
            status: ForgotPasswordStatus.ready,
            clearFailure: true,
          ),
        );
      },
    );
  }

  Future<void> _submitVerify(Emitter<ForgotPasswordState> emit) async {
    final codeError = AuthValidators.recoveryCode(state.code);
    if (codeError != null) {
      emit(state.copyWith(codeError: codeError, clearFailure: true));
      return;
    }
    emit(
      state.copyWith(
        status: ForgotPasswordStatus.submitting,
        clearFailure: true,
      ),
    );
    final result = await _verifyCode(
      identifier: state.identifier.trim(),
      code: AuthValidators.digitsOnly(state.code),
    );
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: ForgotPasswordStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            step: ForgotPasswordStep.reset,
            status: ForgotPasswordStatus.ready,
            clearFailure: true,
          ),
        );
      },
    );
  }

  Future<void> _submitReset(Emitter<ForgotPasswordState> emit) async {
    final passwordError = AuthValidators.newPassword(state.password);
    final confirmPasswordError = AuthValidators.confirmPassword(
      password: state.password,
      confirmation: state.confirmPassword,
    );
    if (passwordError != null || confirmPasswordError != null) {
      emit(
        state.copyWith(
          passwordError: passwordError,
          confirmPasswordError: confirmPasswordError,
          clearPasswordError: passwordError == null,
          clearConfirmPasswordError: confirmPasswordError == null,
          clearFailure: true,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: ForgotPasswordStatus.submitting,
        clearFailure: true,
      ),
    );
    final result = await _resetPassword(
      identifier: state.identifier.trim(),
      code: AuthValidators.digitsOnly(state.code),
      newPassword: state.password,
    );
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: ForgotPasswordStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            step: ForgotPasswordStep.done,
            status: ForgotPasswordStatus.ready,
            clearFailure: true,
          ),
        );
      },
    );
  }
}
