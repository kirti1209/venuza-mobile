import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/error/failures.dart';
import '../../../domain/use_cases/get_pending_registration_use_case.dart';
import '../../../domain/use_cases/resend_phone_otp_use_case.dart';
import '../../../domain/use_cases/verify_phone_otp_use_case.dart';
import '../../../domain/validators/auth_validators.dart';
import 'phone_verification_event.dart';
import 'phone_verification_state.dart';

/// Coordinates OTP entry, resend countdown, and phone verification.
@injectable
class PhoneVerificationBloc
    extends Bloc<PhoneVerificationEvent, PhoneVerificationState> {
  PhoneVerificationBloc(
    this._getPendingRegistration,
    this._verifyPhoneOtp,
    this._resendPhoneOtp,
  ) : super(const PhoneVerificationState()) {
    on<PhoneVerificationStarted>(_onStarted);
    on<PhoneVerificationCountryChanged>(_onCountryChanged);
    on<PhoneVerificationPhoneChanged>(_onPhoneChanged);
    on<PhoneVerificationOtpChanged>(_onOtpChanged);
    on<PhoneVerificationPasswordChanged>(_onPasswordChanged);
    on<PhoneVerificationSubmitted>(_onSubmitted, transformer: droppable());
    on<PhoneVerificationResendPressed>(
      _onResendPressed,
      transformer: droppable(),
    );
    on<PhoneVerificationTicked>(_onTicked);
  }

  final GetPendingRegistrationUseCase _getPendingRegistration;
  final VerifyPhoneOtpUseCase _verifyPhoneOtp;
  final ResendPhoneOtpUseCase _resendPhoneOtp;

  Timer? _timer;

  Future<void> _onStarted(
    PhoneVerificationStarted event,
    Emitter<PhoneVerificationState> emit,
  ) async {
    emit(
      state.copyWith(
        status: PhoneVerificationStatus.loading,
        clearFailure: true,
      ),
    );
    final result = await _getPendingRegistration();
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (pending) {
        if (pending == null) {
          emit(
            state.copyWith(
              status: PhoneVerificationStatus.failure,
              failure: const UnauthorizedFailure(
                message: 'No pending registration found.',
              ),
            ),
          );
          return;
        }
        final requiresPassword = pending.password.isEmpty;
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.ready,
            countryDialCode: pending.countryDialCode.isEmpty
                ? AppConstants.defaultCountryDialCode
                : pending.countryDialCode,
            phone: pending.phone,
            password: pending.password,
            requiresPassword: requiresPassword,
            resendSeconds: AppConstants.otpResendDuration.inSeconds,
            clearFailure: true,
          ),
        );
        _startTimer();
      },
    );
  }

  void _onCountryChanged(
    PhoneVerificationCountryChanged event,
    Emitter<PhoneVerificationState> emit,
  ) {
    emit(
      state.copyWith(
        countryDialCode: event.countryDialCode,
        clearFailure: true,
      ),
    );
  }

  void _onPhoneChanged(
    PhoneVerificationPhoneChanged event,
    Emitter<PhoneVerificationState> emit,
  ) {
    emit(
      state.copyWith(
        phone: event.phone,
        clearPhoneError: true,
        clearFailure: true,
      ),
    );
  }

  void _onOtpChanged(
    PhoneVerificationOtpChanged event,
    Emitter<PhoneVerificationState> emit,
  ) {
    emit(
      state.copyWith(
        otp: AuthValidators.digitsOnly(event.otp),
        clearOtpError: true,
        clearFailure: true,
      ),
    );
  }

  void _onPasswordChanged(
    PhoneVerificationPasswordChanged event,
    Emitter<PhoneVerificationState> emit,
  ) {
    emit(
      state.copyWith(
        password: event.password,
        clearPasswordError: true,
        clearFailure: true,
      ),
    );
  }

  Future<void> _onSubmitted(
    PhoneVerificationSubmitted event,
    Emitter<PhoneVerificationState> emit,
  ) async {
    if (state.isSubmitting || state.isVerified || state.isLoading) {
      return;
    }

    final phoneError = AuthValidators.phone(state.displayPhone);
    final otpError = AuthValidators.otp(state.otp);
    final passwordError = state.requiresPassword
        ? AuthValidators.loginPassword(state.password)
        : null;
    if (phoneError != null || otpError != null || passwordError != null) {
      emit(
        state.copyWith(
          phoneError: phoneError,
          otpError: otpError,
          passwordError: passwordError,
          clearPhoneError: phoneError == null,
          clearOtpError: otpError == null,
          clearPasswordError: passwordError == null,
          clearFailure: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: PhoneVerificationStatus.submitting,
        clearFailure: true,
      ),
    );
    final result = await _verifyPhoneOtp(
      phone: state.displayPhone,
      otp: state.otp,
      password: state.password,
    );
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (_) {
        _timer?.cancel();
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.verified,
            clearFailure: true,
          ),
        );
      },
    );
  }

  Future<void> _onResendPressed(
    PhoneVerificationResendPressed event,
    Emitter<PhoneVerificationState> emit,
  ) async {
    if (!state.canResend) {
      return;
    }
    emit(state.copyWith(status: PhoneVerificationStatus.submitting));
    final result = await _resendPhoneOtp(phone: state.displayPhone);
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.ready,
            resendSeconds: AppConstants.otpResendDuration.inSeconds,
            clearFailure: true,
          ),
        );
        _startTimer();
      },
    );
  }

  void _onTicked(
    PhoneVerificationTicked event,
    Emitter<PhoneVerificationState> emit,
  ) {
    if (state.resendSeconds <= 0) {
      _timer?.cancel();
      return;
    }
    emit(state.copyWith(resendSeconds: state.resendSeconds - 1));
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!isClosed) {
        add(const PhoneVerificationTicked());
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
