import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/auth_user.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/login_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/sign_in_with_provider_use_case.dart';
import 'package:venuza/features/auth/domain/validators/auth_validators.dart';
import 'package:venuza/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:venuza/features/auth/presentation/bloc/login/login_event.dart';
import 'package:venuza/features/auth/presentation/bloc/login/login_state.dart';

class _AuthRepository implements AuthRepository {
  bool failLogin = false;
  bool slowLogin = false;
  int loginCalls = 0;

  static const session = AuthSession(
    accessToken: 'token',
    refreshToken: 'refresh',
    user: AuthUser(
      id: '1',
      fullName: 'Aarav Mehta',
      email: 'aarav.mehta@venuza.example',
      phone: '+91 98450 12345',
    ),
  );

  @override
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  }) async {
    loginCalls += 1;
    if (slowLogin) {
      await Future<void>.delayed(const Duration(milliseconds: 40));
    }
    if (failLogin) {
      return const ResultFailure(UnauthorizedFailure());
    }
    return const Success(session);
  }

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) async {
    return const ResultFailure(
      UnsupportedFailure(message: 'Social sign-in is not available.'),
    );
  }

  @override
  Future<Result<void>> clearSession() async => const Success(null);

  @override
  Future<Result<void>> clearAuthState() async => const Success(null);

  @override
  Future<Result<AuthSession?>> currentSession() async => const Success(null);

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() async =>
      const Success(null);

  @override
  Future<Result<void>> register(PendingRegistration registration) async =>
      const Success(null);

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
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) async => const Success(session);
}

void main() {
  late _AuthRepository repository;

  setUp(() {
    repository = _AuthRepository();
  });

  LoginBloc buildBloc() {
    return LoginBloc(
      LoginUseCase(repository),
      SignInWithProviderUseCase(repository),
    );
  }

  blocTest<LoginBloc, LoginState>(
    'rejects an empty form without calling login',
    build: buildBloc,
    act: (bloc) => bloc.add(const LoginSubmitted()),
    expect: () => const [
      LoginState(
        identifierError: AuthFieldError.identifierRequired,
        passwordError: AuthFieldError.passwordRequired,
      ),
    ],
    verify: (_) => expect(repository.loginCalls, 0),
  );

  blocTest<LoginBloc, LoginState>(
    'signs in with valid credentials',
    build: buildBloc,
    act: (bloc) {
      bloc
        ..add(const LoginIdentifierChanged('aarav.mehta@venuza.example'))
        ..add(const LoginPasswordChanged('Venuza@2026'))
        ..add(const LoginSubmitted());
    },
    expect: () => const [
      LoginState(identifier: 'aarav.mehta@venuza.example'),
      LoginState(
        identifier: 'aarav.mehta@venuza.example',
        password: 'Venuza@2026',
      ),
      LoginState(
        status: LoginStatus.submitting,
        identifier: 'aarav.mehta@venuza.example',
        password: 'Venuza@2026',
      ),
      LoginState(
        status: LoginStatus.success,
        identifier: 'aarav.mehta@venuza.example',
        password: 'Venuza@2026',
      ),
    ],
  );

  blocTest<LoginBloc, LoginState>(
    'surfaces unauthorized credentials as a recoverable failure',
    build: () {
      repository.failLogin = true;
      return buildBloc();
    },
    seed: () => const LoginState(
      identifier: 'aarav.mehta@venuza.example',
      password: 'wrong-password',
    ),
    act: (bloc) => bloc.add(const LoginSubmitted()),
    expect: () => const [
      LoginState(
        status: LoginStatus.submitting,
        identifier: 'aarav.mehta@venuza.example',
        password: 'wrong-password',
      ),
      LoginState(
        status: LoginStatus.failure,
        identifier: 'aarav.mehta@venuza.example',
        password: 'wrong-password',
        failure: UnauthorizedFailure(),
      ),
    ],
  );

  blocTest<LoginBloc, LoginState>(
    'toggles password visibility',
    build: buildBloc,
    act: (bloc) => bloc.add(const LoginPasswordVisibilityToggled()),
    expect: () => const [LoginState(obscurePassword: false)],
  );

  blocTest<LoginBloc, LoginState>(
    'marks social sign-in as unavailable',
    build: buildBloc,
    act: (bloc) => bloc.add(const LoginProviderPressed(AuthProvider.google)),
    expect: () => const [
      LoginState(status: LoginStatus.submitting),
      LoginState(
        status: LoginStatus.failure,
        failure: UnsupportedFailure(
          message: 'Social sign-in is not available.',
        ),
      ),
    ],
  );

  blocTest<LoginBloc, LoginState>(
    'drops duplicate login submissions while one is in flight',
    build: () {
      repository.slowLogin = true;
      return buildBloc();
    },
    seed: () => const LoginState(
      identifier: 'aarav.mehta@venuza.example',
      password: 'Venuza@2026',
    ),
    act: (bloc) {
      bloc
        ..add(const LoginSubmitted())
        ..add(const LoginSubmitted())
        ..add(const LoginSubmitted());
    },
    wait: const Duration(milliseconds: 80),
    verify: (_) => expect(repository.loginCalls, 1),
  );
}
