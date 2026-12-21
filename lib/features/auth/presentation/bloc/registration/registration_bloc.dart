import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../domain/entities/pending_registration.dart';
import '../../../domain/use_cases/register_account_use_case.dart';
import '../../../domain/validators/auth_validators.dart';
import 'registration_event.dart';
import 'registration_state.dart';

/// Coordinates registration form validation and account creation.
@injectable
class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  RegistrationBloc(this._register) : super(const RegistrationState()) {
    on<RegistrationFullNameChanged>(_onFullNameChanged);
    on<RegistrationEmailChanged>(_onEmailChanged);
    on<RegistrationPhoneChanged>(_onPhoneChanged);
    on<RegistrationPasswordChanged>(_onPasswordChanged);
    on<RegistrationConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<RegistrationTermsToggled>(_onTermsToggled);
    on<RegistrationSubmitted>(_onSubmitted, transformer: droppable());
  }

  final RegisterAccountUseCase _register;

  void _onFullNameChanged(
    RegistrationFullNameChanged event,
    Emitter<RegistrationState> emit,
  ) {
    emit(
      state.copyWith(
        fullName: event.fullName,
        status: RegistrationStatus.initial,
        clearFullNameError: true,
        clearFailure: true,
      ),
    );
  }

  void _onEmailChanged(
    RegistrationEmailChanged event,
    Emitter<RegistrationState> emit,
  ) {
    emit(
      state.copyWith(
        email: event.email,
        status: RegistrationStatus.initial,
        clearEmailError: true,
        clearFailure: true,
      ),
    );
  }

  void _onPhoneChanged(
    RegistrationPhoneChanged event,
    Emitter<RegistrationState> emit,
  ) {
    emit(
      state.copyWith(
        phone: event.phone,
        status: RegistrationStatus.initial,
        clearPhoneError: true,
        clearFailure: true,
      ),
    );
  }

  void _onPasswordChanged(
    RegistrationPasswordChanged event,
    Emitter<RegistrationState> emit,
  ) {
    emit(
      state.copyWith(
        password: event.password,
        status: RegistrationStatus.initial,
        clearPasswordError: true,
        clearFailure: true,
      ),
    );
  }

  void _onConfirmPasswordChanged(
    RegistrationConfirmPasswordChanged event,
    Emitter<RegistrationState> emit,
  ) {
    emit(
      state.copyWith(
        confirmPassword: event.confirmPassword,
        status: RegistrationStatus.initial,
        clearConfirmPasswordError: true,
        clearFailure: true,
      ),
    );
  }

  void _onTermsToggled(
    RegistrationTermsToggled event,
    Emitter<RegistrationState> emit,
  ) {
    emit(
      state.copyWith(
        acceptedTerms: !state.acceptedTerms,
        clearTermsError: true,
        clearFailure: true,
      ),
    );
  }

  Future<void> _onSubmitted(
    RegistrationSubmitted event,
    Emitter<RegistrationState> emit,
  ) async {
    if (state.isSubmitting) {
      return;
    }

    final fullNameError = AuthValidators.fullName(state.fullName);
    final emailError = AuthValidators.email(state.email);
    final phoneError = AuthValidators.phone(state.phone);
    final passwordError = AuthValidators.newPassword(state.password);
    final confirmPasswordError = AuthValidators.confirmPassword(
      password: state.password,
      confirmation: state.confirmPassword,
    );
    final termsError = AuthValidators.termsAccepted(state.acceptedTerms);

    if (fullNameError != null ||
        emailError != null ||
        phoneError != null ||
        passwordError != null ||
        confirmPasswordError != null ||
        termsError != null) {
      emit(
        state.copyWith(
          fullNameError: fullNameError,
          emailError: emailError,
          phoneError: phoneError,
          passwordError: passwordError,
          confirmPasswordError: confirmPasswordError,
          termsError: termsError,
          clearFullNameError: fullNameError == null,
          clearEmailError: emailError == null,
          clearPhoneError: phoneError == null,
          clearPasswordError: passwordError == null,
          clearConfirmPasswordError: confirmPasswordError == null,
          clearTermsError: termsError == null,
          clearFailure: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(status: RegistrationStatus.submitting, clearFailure: true),
    );
    final result = await _register(
      PendingRegistration(
        fullName: state.fullName.trim(),
        email: state.email.trim(),
        phone: state.phone.trim(),
        countryDialCode: AppConstants.defaultCountryDialCode,
        password: state.password,
      ),
    );
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(status: RegistrationStatus.failure, failure: failure),
        );
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            status: RegistrationStatus.success,
            clearFailure: true,
          ),
        );
      },
    );
  }
}
