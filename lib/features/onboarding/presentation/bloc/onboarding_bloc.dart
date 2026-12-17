import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/use_cases/check_onboarding_status_use_case.dart';
import '../../domain/use_cases/complete_onboarding_use_case.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

/// Coordinates onboarding paging, skip, completion, and retry.
@injectable
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc(this._checkStatus, this._completeOnboarding)
    : super(const OnboardingState()) {
    on<OnboardingStarted>(_onStarted);
    on<OnboardingPageChanged>(_onPageChanged);
    on<OnboardingNextPressed>(_onNextPressed);
    on<OnboardingSkipPressed>(_onSkipPressed);
    on<OnboardingAutoAdvanced>(_onAutoAdvanced);
    on<OnboardingRetryPressed>(_onRetryPressed);
  }

  final CheckOnboardingStatusUseCase _checkStatus;
  final CompleteOnboardingUseCase _completeOnboarding;

  Future<void> _onStarted(
    OnboardingStarted event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.isCompleting || state.isCompleted) {
      return;
    }
    emit(
      state.copyWith(
        status: OnboardingStatus.loading,
        contentReady: false,
        clearFailure: true,
      ),
    );
    final result = await _checkStatus();
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: OnboardingStatus.failure,
            contentReady: false,
            failure: failure,
          ),
        );
      },
      onSuccess: (completed) {
        emit(
          state.copyWith(
            status: completed
                ? OnboardingStatus.completed
                : OnboardingStatus.ready,
            contentReady: !completed,
            clearFailure: true,
          ),
        );
      },
    );
  }

  void _onPageChanged(
    OnboardingPageChanged event,
    Emitter<OnboardingState> emit,
  ) {
    if (!state.isReady) {
      return;
    }
    emit(state.copyWith(pageIndex: event.index, clearFailure: true));
  }

  Future<void> _onNextPressed(
    OnboardingNextPressed event,
    Emitter<OnboardingState> emit,
  ) async {
    if (!state.isReady) {
      return;
    }
    if (state.isLastPage) {
      await _finish(emit);
      return;
    }
    emit(state.copyWith(pageIndex: state.pageIndex + 1, clearFailure: true));
  }

  Future<void> _onSkipPressed(
    OnboardingSkipPressed event,
    Emitter<OnboardingState> emit,
  ) async {
    if (!state.isReady) {
      return;
    }
    await _finish(emit);
  }

  void _onAutoAdvanced(
    OnboardingAutoAdvanced event,
    Emitter<OnboardingState> emit,
  ) {
    if (!state.isReady || state.isLastPage) {
      return;
    }
    emit(state.copyWith(pageIndex: state.pageIndex + 1, clearFailure: true));
  }

  Future<void> _onRetryPressed(
    OnboardingRetryPressed event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.isCompleting || state.isCompleted) {
      return;
    }
    if (!state.contentReady) {
      await _onStarted(const OnboardingStarted(), emit);
      return;
    }
    await _finish(emit);
  }

  Future<void> _finish(Emitter<OnboardingState> emit) async {
    if (state.isCompleting || state.isCompleted || !state.contentReady) {
      return;
    }
    emit(
      state.copyWith(status: OnboardingStatus.completing, clearFailure: true),
    );
    final result = await _completeOnboarding();
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: OnboardingStatus.ready,
            contentReady: true,
            failure: failure,
          ),
        );
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            status: OnboardingStatus.completed,
            contentReady: true,
            clearFailure: true,
          ),
        );
      },
    );
  }
}
