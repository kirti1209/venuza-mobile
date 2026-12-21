import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/request_password_reset_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/verify_password_reset_code_use_case.dart';
import 'package:venuza/features/auth/presentation/bloc/forgot_password/forgot_password_bloc.dart';
import 'package:venuza/features/auth/presentation/bloc/forgot_password/forgot_password_event.dart';
import 'package:venuza/features/auth/presentation/bloc/forgot_password/forgot_password_state.dart';

class _AuthRepository implements AuthRepository {
  bool failCode = false;

  @override
  Future<Result<void>> requestPasswordReset({
    required String identifier,
  }) async => const Success(null);

  @override
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async {
    if (failCode) {
      return const ResultFailure(UnauthorizedFailure());
    }
    return const Success(null);
  }

  @override
  Future<Result<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async => const Success(null);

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
      const Success(null);

  @override
  Future<Result<void>> register(PendingRegistration registration) async =>
      const Success(null);

  @override
  Future<Result<void>> resendPhoneOtp({required String phone}) async =>
      const Success(null);

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) async =>
      const ResultFailure(UnexpectedFailure());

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

  ForgotPasswordBloc buildBloc() {
    return ForgotPasswordBloc(
      RequestPasswordResetUseCase(repository),
      VerifyPasswordResetCodeUseCase(repository),
      ResetPasswordUseCase(repository),
    );
  }

  blocTest<ForgotPasswordBloc, ForgotPasswordState>(
    'advances through recovery after a valid identifier and code',
    build: buildBloc,
    act: (bloc) async {
      bloc
        ..add(
          const ForgotPasswordIdentifierChanged('aarav.mehta@venuza.example'),
        )
        ..add(const ForgotPasswordSubmitted());
      await bloc.stream.firstWhere(
        (state) => state.step == ForgotPasswordStep.verify,
      );
      bloc
        ..add(const ForgotPasswordCodeChanged('482910'))
        ..add(const ForgotPasswordSubmitted());
      await bloc.stream.firstWhere(
        (state) => state.step == ForgotPasswordStep.reset,
      );
      bloc
        ..add(const ForgotPasswordNewPasswordChanged('Venuza#2027'))
        ..add(const ForgotPasswordConfirmPasswordChanged('Venuza#2027'))
        ..add(const ForgotPasswordSubmitted());
    },
    verify: (bloc) {
      expect(bloc.state.step, ForgotPasswordStep.done);
    },
  );

  blocTest<ForgotPasswordBloc, ForgotPasswordState>(
    'keeps the verify step when the recovery code is rejected',
    build: () {
      repository.failCode = true;
      return buildBloc();
    },
    seed: () => const ForgotPasswordState(
      step: ForgotPasswordStep.verify,
      identifier: 'aarav.mehta@venuza.example',
      code: '000000',
    ),
    act: (bloc) => bloc.add(const ForgotPasswordSubmitted()),
    expect: () => const [
      ForgotPasswordState(
        step: ForgotPasswordStep.verify,
        status: ForgotPasswordStatus.submitting,
        identifier: 'aarav.mehta@venuza.example',
        code: '000000',
      ),
      ForgotPasswordState(
        step: ForgotPasswordStep.verify,
        status: ForgotPasswordStatus.failure,
        identifier: 'aarav.mehta@venuza.example',
        code: '000000',
        failure: UnauthorizedFailure(),
      ),
    ],
  );
}
