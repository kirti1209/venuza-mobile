import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../auth/domain/use_cases/check_auth_status_use_case.dart';
import '../../../location/domain/use_cases/check_location_setup_use_case.dart';
import '../../../onboarding/domain/use_cases/check_onboarding_status_use_case.dart';
import '../../domain/use_cases/initialize_splash_use_case.dart';
import 'splash_event.dart';
import 'splash_state.dart';

/// Coordinates splash initialization and automatic handoff to the app.
@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc(
    this._initializeSplash,
    this._checkOnboardingStatus,
    this._checkAuthStatus,
    this._checkLocationSetup,
  ) : super(const SplashState.initial()) {
    on<SplashStarted>(_onStarted);
  }

  final InitializeSplashUseCase _initializeSplash;
  final CheckOnboardingStatusUseCase _checkOnboardingStatus;
  final CheckAuthStatusUseCase _checkAuthStatus;
  final CheckLocationSetupUseCase _checkLocationSetup;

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
        await onboarding.fold(
          onFailure: (failure) async {
            emit(
              state.copyWith(status: SplashStatus.failure, failure: failure),
            );
          },
          onSuccess: (completed) async {
            if (!completed) {
              emit(
                state.copyWith(
                  status: SplashStatus.ready,
                  onboardingCompleted: false,
                  authenticated: false,
                  locationSetupCompleted: false,
                  clearFailure: true,
                ),
              );
              emit(state.copyWith(status: SplashStatus.completed));
              return;
            }

            final auth = await _checkAuthStatus();
            await auth.fold(
              onFailure: (failure) async {
                emit(
                  state.copyWith(
                    status: SplashStatus.failure,
                    failure: failure,
                  ),
                );
              },
              onSuccess: (authenticated) async {
                if (!authenticated) {
                  emit(
                    state.copyWith(
                      status: SplashStatus.ready,
                      onboardingCompleted: true,
                      authenticated: false,
                      locationSetupCompleted: false,
                      clearFailure: true,
                    ),
                  );
                  emit(state.copyWith(status: SplashStatus.completed));
                  return;
                }

                final location = await _checkLocationSetup();
                location.fold(
                  onFailure: (failure) {
                    emit(
                      state.copyWith(
                        status: SplashStatus.failure,
                        failure: failure,
                      ),
                    );
                  },
                  onSuccess: (locationCompleted) {
                    emit(
                      state.copyWith(
                        status: SplashStatus.ready,
                        onboardingCompleted: true,
                        authenticated: true,
                        locationSetupCompleted: locationCompleted,
                        clearFailure: true,
                      ),
                    );
                    emit(state.copyWith(status: SplashStatus.completed));
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
