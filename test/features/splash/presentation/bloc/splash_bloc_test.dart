import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/auth_user.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/check_auth_status_use_case.dart';
import 'package:venuza/features/location/domain/entities/location_permission_status.dart';
import 'package:venuza/features/location/domain/repositories/location_repository.dart';
import 'package:venuza/features/location/domain/use_cases/check_location_setup_use_case.dart';
import 'package:venuza/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:venuza/features/onboarding/domain/use_cases/check_onboarding_status_use_case.dart';
import 'package:venuza/features/splash/domain/use_cases/initialize_splash_use_case.dart';
import 'package:venuza/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:venuza/features/splash/presentation/bloc/splash_event.dart';
import 'package:venuza/features/splash/presentation/bloc/splash_state.dart';

class _SuccessSplashUseCase extends InitializeSplashUseCase {
  @override
  Future<Result<void>> call({Duration minimumDuration = Duration.zero}) async {
    return const Success(null);
  }
}

class _FailingSplashUseCase extends InitializeSplashUseCase {
  @override
  Future<Result<void>> call({Duration minimumDuration = Duration.zero}) async {
    return const ResultFailure(UnexpectedFailure());
  }
}

class _OnboardingRepository implements OnboardingRepository {
  _OnboardingRepository({this.completed = false, this.failRead = false});

  bool completed;
  bool failRead;

  @override
  Future<Result<bool>> isCompleted() async {
    if (failRead) {
      return const ResultFailure(UnexpectedFailure());
    }
    return Success(completed);
  }

  @override
  Future<Result<void>> complete() async => const Success(null);
}

class _AuthRepository implements AuthRepository {
  _AuthRepository({this.authenticated = false});

  bool authenticated;
  bool failRead = false;

  @override
  Future<Result<AuthSession?>> currentSession() async {
    if (failRead) {
      return const ResultFailure(UnexpectedFailure());
    }
    if (!authenticated) {
      return const Success(null);
    }
    return const Success(
      AuthSession(
        accessToken: 'token',
        refreshToken: 'refresh',
        user: AuthUser(
          id: '1',
          fullName: 'Aarav Mehta',
          email: 'aarav.mehta@venuza.example',
          phone: '+91 98450 12345',
        ),
      ),
    );
  }

  @override
  Future<Result<void>> clearSession() async => const Success(null);

  @override
  Future<Result<void>> clearAuthState() async => const Success(null);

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

class _LocationRepository implements LocationRepository {
  _LocationRepository({this.completed = false});

  bool completed;
  bool failRead = false;

  @override
  Future<Result<bool>> isSetupCompleted() async {
    if (failRead) {
      return const ResultFailure(UnexpectedFailure());
    }
    return Success(completed);
  }

  @override
  Future<Result<void>> clearSetup() async => const Success(null);

  @override
  Future<Result<void>> completeSetup({required bool permissionGranted}) async =>
      const Success(null);

  @override
  Future<Result<LocationPermissionStatus>> requestPermission() async =>
      const Success(LocationPermissionStatus.granted);

  @override
  Future<Result<void>> saveSelectedCity(String cityId) async =>
      const Success(null);

  @override
  Future<Result<String?>> selectedCity() async => const Success(null);
}

SplashBloc _bloc({
  InitializeSplashUseCase? splash,
  required _OnboardingRepository repository,
  _AuthRepository? auth,
  _LocationRepository? location,
}) {
  return SplashBloc(
    splash ?? _SuccessSplashUseCase(),
    CheckOnboardingStatusUseCase(repository),
    CheckAuthStatusUseCase(auth ?? _AuthRepository()),
    CheckLocationSetupUseCase(location ?? _LocationRepository()),
  );
}

void main() {
  setUp(_resetRetryRepository);

  group('SplashBloc', () {
    test('starts in the initial state', () {
      final bloc = _bloc(repository: _OnboardingRepository());
      expect(bloc.state, const SplashState.initial());
      bloc.close();
    });

    blocTest<SplashBloc, SplashState>(
      'reads onboarding status and selects the incomplete destination',
      build: () => _bloc(repository: _OnboardingRepository()),
      act: (bloc) => bloc.add(const SplashStarted()),
      expect: () => const [
        SplashState(status: SplashStatus.loading),
        SplashState(status: SplashStatus.ready),
        SplashState(status: SplashStatus.completed),
      ],
      verify: (bloc) {
        expect(bloc.state.onboardingCompleted, isFalse);
      },
    );

    blocTest<SplashBloc, SplashState>(
      'completed onboarding without a session selects login',
      build: () => _bloc(repository: _OnboardingRepository(completed: true)),
      act: (bloc) => bloc.add(const SplashStarted()),
      expect: () => const [
        SplashState(status: SplashStatus.loading),
        SplashState(status: SplashStatus.ready, onboardingCompleted: true),
        SplashState(status: SplashStatus.completed, onboardingCompleted: true),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'authenticated user with location setup selects home',
      build: () => _bloc(
        repository: _OnboardingRepository(completed: true),
        auth: _AuthRepository(authenticated: true),
        location: _LocationRepository(completed: true),
      ),
      act: (bloc) => bloc.add(const SplashStarted()),
      expect: () => const [
        SplashState(status: SplashStatus.loading),
        SplashState(
          status: SplashStatus.ready,
          onboardingCompleted: true,
          authenticated: true,
          locationSetupCompleted: true,
        ),
        SplashState(
          status: SplashStatus.completed,
          onboardingCompleted: true,
          authenticated: true,
          locationSetupCompleted: true,
        ),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'emits loading then failure when initialization fails',
      build: () => _bloc(
        splash: _FailingSplashUseCase(),
        repository: _OnboardingRepository(),
      ),
      act: (bloc) => bloc.add(const SplashStarted()),
      expect: () => const [
        SplashState(status: SplashStatus.loading),
        SplashState(status: SplashStatus.failure, failure: UnexpectedFailure()),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'storage read failure is recoverable and does not choose a destination',
      build: () => _bloc(repository: _OnboardingRepository(failRead: true)),
      act: (bloc) => bloc.add(const SplashStarted()),
      expect: () => const [
        SplashState(status: SplashStatus.loading),
        SplashState(status: SplashStatus.failure, failure: UnexpectedFailure()),
      ],
      verify: (bloc) {
        expect(bloc.state.isCompleted, isFalse);
        expect(bloc.state.onboardingCompleted, isFalse);
      },
    );

    blocTest<SplashBloc, SplashState>(
      'retry after a storage read failure selects the destination',
      build: () => _bloc(repository: _retryRepository),
      act: (bloc) async {
        bloc.add(const SplashStarted());
        await bloc.stream.firstWhere((state) => state.hasFailure);
        _retryRepository.failRead = false;
        bloc.add(const SplashStarted());
      },
      expect: () => const [
        SplashState(status: SplashStatus.loading),
        SplashState(status: SplashStatus.failure, failure: UnexpectedFailure()),
        SplashState(status: SplashStatus.loading),
        SplashState(status: SplashStatus.ready),
        SplashState(status: SplashStatus.completed),
      ],
    );
  });
}

late _OnboardingRepository _retryRepository;

void _resetRetryRepository() {
  _retryRepository = _OnboardingRepository(failRead: true);
}
