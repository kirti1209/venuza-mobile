import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/utils/result.dart';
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

SplashBloc _bloc({
  InitializeSplashUseCase? splash,
  required _OnboardingRepository repository,
}) {
  return SplashBloc(
    splash ?? _SuccessSplashUseCase(),
    CheckOnboardingStatusUseCase(repository),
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
      'reads onboarding status and selects the completed destination',
      build: () => _bloc(repository: _OnboardingRepository(completed: true)),
      act: (bloc) => bloc.add(const SplashStarted()),
      expect: () => const [
        SplashState(status: SplashStatus.loading),
        SplashState(status: SplashStatus.ready, onboardingCompleted: true),
        SplashState(status: SplashStatus.completed, onboardingCompleted: true),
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
