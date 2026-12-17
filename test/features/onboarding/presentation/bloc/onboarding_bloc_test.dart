import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:venuza/features/onboarding/domain/use_cases/check_onboarding_status_use_case.dart';
import 'package:venuza/features/onboarding/domain/use_cases/complete_onboarding_use_case.dart';
import 'package:venuza/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:venuza/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:venuza/features/onboarding/presentation/bloc/onboarding_state.dart';

class _MemoryOnboardingRepository implements OnboardingRepository {
  bool completed = false;
  bool failRead = false;
  bool failWrite = false;
  int completeCalls = 0;

  @override
  Future<Result<bool>> isCompleted() async {
    if (failRead) {
      return const ResultFailure(UnexpectedFailure());
    }
    return Success(completed);
  }

  @override
  Future<Result<void>> complete() async {
    completeCalls += 1;
    if (failWrite) {
      return const ResultFailure(UnexpectedFailure());
    }
    completed = true;
    return const Success(null);
  }
}

void main() {
  late _MemoryOnboardingRepository repository;

  setUp(() {
    repository = _MemoryOnboardingRepository();
  });

  OnboardingBloc buildBloc() {
    return OnboardingBloc(
      CheckOnboardingStatusUseCase(repository),
      CompleteOnboardingUseCase(repository),
    );
  }

  const ready = OnboardingState(
    status: OnboardingStatus.ready,
    contentReady: true,
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'shows onboarding when it has not been completed',
    build: buildBloc,
    act: (bloc) => bloc.add(const OnboardingStarted()),
    expect: () => const [
      OnboardingState(status: OnboardingStatus.loading),
      ready,
    ],
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'already-completed startup skips the onboarding content',
    build: () {
      repository.completed = true;
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OnboardingStarted()),
    expect: () => const [
      OnboardingState(status: OnboardingStatus.loading),
      OnboardingState(status: OnboardingStatus.completed),
    ],
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'storage read failure stays recoverable and does not complete onboarding',
    build: () {
      repository.failRead = true;
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OnboardingStarted()),
    expect: () => const [
      OnboardingState(status: OnboardingStatus.loading),
      OnboardingState(
        status: OnboardingStatus.failure,
        failure: UnexpectedFailure(),
      ),
    ],
    verify: (_) {
      expect(repository.completed, isFalse);
    },
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'retry after a storage read failure loads onboarding',
    build: () {
      repository.failRead = true;
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const OnboardingStarted());
      await bloc.stream.firstWhere((state) => state.hasLoadFailure);
      repository.failRead = false;
      bloc.add(const OnboardingRetryPressed());
    },
    expect: () => const [
      OnboardingState(status: OnboardingStatus.loading),
      OnboardingState(
        status: OnboardingStatus.failure,
        failure: UnexpectedFailure(),
      ),
      OnboardingState(status: OnboardingStatus.loading),
      ready,
    ],
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'advances to the next page',
    build: buildBloc,
    seed: () => ready,
    act: (bloc) => bloc.add(const OnboardingNextPressed()),
    expect: () => const [
      OnboardingState(
        status: OnboardingStatus.ready,
        pageIndex: 1,
        contentReady: true,
      ),
    ],
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'completes onboarding from skip',
    build: buildBloc,
    seed: () => ready,
    act: (bloc) => bloc.add(const OnboardingSkipPressed()),
    expect: () => const [
      OnboardingState(status: OnboardingStatus.completing, contentReady: true),
      OnboardingState(status: OnboardingStatus.completed, contentReady: true),
    ],
    verify: (_) {
      expect(repository.completed, isTrue);
    },
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'completes onboarding from the last page',
    build: buildBloc,
    seed: () => const OnboardingState(
      status: OnboardingStatus.ready,
      pageIndex: 2,
      contentReady: true,
    ),
    act: (bloc) => bloc.add(const OnboardingNextPressed()),
    expect: () => const [
      OnboardingState(
        status: OnboardingStatus.completing,
        pageIndex: 2,
        contentReady: true,
      ),
      OnboardingState(
        status: OnboardingStatus.completed,
        pageIndex: 2,
        contentReady: true,
      ),
    ],
    verify: (_) {
      expect(repository.completed, isTrue);
    },
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'storage write failure does not mark onboarding completed',
    build: () {
      repository.failWrite = true;
      return buildBloc();
    },
    seed: () => ready,
    act: (bloc) => bloc.add(const OnboardingSkipPressed()),
    expect: () => const [
      OnboardingState(status: OnboardingStatus.completing, contentReady: true),
      OnboardingState(
        status: OnboardingStatus.ready,
        contentReady: true,
        failure: UnexpectedFailure(),
      ),
    ],
    verify: (_) {
      expect(repository.completed, isFalse);
    },
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'retry after a storage write failure can complete onboarding',
    build: () {
      repository.failWrite = true;
      return buildBloc();
    },
    seed: () => ready,
    act: (bloc) async {
      bloc.add(const OnboardingSkipPressed());
      await bloc.stream.firstWhere((state) => state.hasFailure);
      repository.failWrite = false;
      bloc.add(const OnboardingRetryPressed());
    },
    expect: () => const [
      OnboardingState(status: OnboardingStatus.completing, contentReady: true),
      OnboardingState(
        status: OnboardingStatus.ready,
        contentReady: true,
        failure: UnexpectedFailure(),
      ),
      OnboardingState(status: OnboardingStatus.completing, contentReady: true),
      OnboardingState(status: OnboardingStatus.completed, contentReady: true),
    ],
    verify: (_) {
      expect(repository.completed, isTrue);
    },
  );

  blocTest<OnboardingBloc, OnboardingState>(
    'ignores duplicate completion events while a write is in flight',
    build: buildBloc,
    seed: () => ready,
    act: (bloc) {
      bloc
        ..add(const OnboardingSkipPressed())
        ..add(const OnboardingSkipPressed())
        ..add(const OnboardingNextPressed());
    },
    expect: () => const [
      OnboardingState(status: OnboardingStatus.completing, contentReady: true),
      OnboardingState(status: OnboardingStatus.completed, contentReady: true),
    ],
    verify: (_) {
      expect(repository.completeCalls, 1);
    },
  );
}
