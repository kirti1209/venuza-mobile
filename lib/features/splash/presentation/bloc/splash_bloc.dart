import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../onboarding/domain/use_cases/check_onboarding_status_use_case.dart';
import '../../domain/use_cases/initialize_splash_use_case.dart';
import 'splash_event.dart';
import 'splash_state.dart';

/// Coordinates splash initialization and automatic handoff to the app.
@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc(this._initializeSplash, this._checkOnboardingStatus)
    : super(const SplashState.initial()) {
    on<SplashStarted>(_onStarted);
  }

  final InitializeSplashUseCase _initializeSplash;
  final CheckOnboardingStatusUseCase _checkOnboardingStatus;

  Future<void> _onStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    if (state.isCompleted) {
      return;
    }
    emit(state.copyWith(status: SplashStatus.loading, clearFailure: true));

    final result = await _initializeSplash();
    await result.fold(
      onFailure: (failure) async {
        emit(state.copyWith(status: SplashStatus.failure, failure: failure));
      },
      onSuccess: (_) async {
        final onboarding = await _checkOnboardingStatus();
        onboarding.fold(
          onFailure: (failure) {
            emit(
              state.copyWith(status: SplashStatus.failure, failure: failure),
            );
          },
          onSuccess: (completed) {
            emit(
              state.copyWith(
                status: SplashStatus.ready,
                onboardingCompleted: completed,
                clearFailure: true,
              ),
            );
            emit(state.copyWith(status: SplashStatus.completed));
          },
        );
      },
    );
  }
}
