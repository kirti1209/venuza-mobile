import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/register_account_use_case.dart';
import 'package:venuza/features/auth/domain/validators/auth_validators.dart';
import 'package:venuza/features/auth/presentation/bloc/registration/registration_bloc.dart';
import 'package:venuza/features/auth/presentation/bloc/registration/registration_event.dart';
import 'package:venuza/features/auth/presentation/bloc/registration/registration_state.dart';

class _AuthRepository implements AuthRepository {
  PendingRegistration? registered;

  @override
  Future<Result<void>> register(PendingRegistration registration) async {
    registered = registration;
    return const Success(null);
  }

  @override
  Future<Result<void>> clearSession() async => const Success(null);

  @override
  Future<Result<void>> clearAuthState() async => const Success(null);

  @override
  Future<Result<AuthSession?>> currentSession() async => const Success(null);

  @override
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  }) async => const ResultFailure(UnexpectedFailure());

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() async =>
      Success(registered);

  @override
  Future<Result<void>> requestPasswordReset({
    required String identifier,
  }) async => const Success(null);

  @override
  Future<Result<void>> resendPhoneOtp({required String phone}) async =>
      const Success(null);

  @override
  Future<Result<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) async =>
      const ResultFailure(UnexpectedFailure());

  @override
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) async => const ResultFailure(UnexpectedFailure());
}

void main() {
  late _AuthRepository repository;

  setUp(() {
    repository = _AuthRepository();
  });

  RegistrationBloc buildBloc() =>
      RegistrationBloc(RegisterAccountUseCase(repository));

  blocTest<RegistrationBloc, RegistrationState>(
    'requires every registration field and accepted terms',
    build: buildBloc,
    act: (bloc) => bloc.add(const RegistrationSubmitted()),
    expect: () => const [
      RegistrationState(
        fullNameError: AuthFieldError.fullNameRequired,
        emailError: AuthFieldError.emailRequired,
        phoneError: AuthFieldError.phoneRequired,
        passwordError: AuthFieldError.passwordRequired,
        confirmPasswordError: AuthFieldError.confirmPasswordRequired,
        termsError: AuthFieldError.termsRequired,
      ),
    ],
  );

  blocTest<RegistrationBloc, RegistrationState>(
    'submits a valid registration',
    build: buildBloc,
    act: (bloc) {
      bloc
        ..add(const RegistrationFullNameChanged('Aarav Mehta'))
        ..add(const RegistrationEmailChanged('new.user@venuza.example'))
        ..add(const RegistrationPhoneChanged('+91 98450 12345'))
        ..add(const RegistrationPasswordChanged('Venuza@2026'))
        ..add(const RegistrationConfirmPasswordChanged('Venuza@2026'))
        ..add(const RegistrationTermsToggled())
        ..add(const RegistrationSubmitted());
    },
    verify: (bloc) {
      expect(bloc.state.isSuccess, isTrue);
      expect(repository.registered?.email, 'new.user@venuza.example');
    },
  );
}
