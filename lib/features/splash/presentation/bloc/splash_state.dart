import '../../../../core/error/failures.dart';
import '../../../../core/router/route_paths.dart';

/// Lifecycle of the splash experience.
enum SplashStatus { initial, loading, ready, failure, completed }

/// Immutable splash presentation state.
final class SplashState {
  const SplashState({
    this.status = SplashStatus.initial,
    this.onboardingCompleted = false,
    this.authenticated = false,
    this.locationSetupCompleted = false,
    this.failure,
  });

  const SplashState.initial() : this();

  final SplashStatus status;
  final bool onboardingCompleted;
  final bool authenticated;
  final bool locationSetupCompleted;
  final Failure? failure;

  bool get isLoading =>
      status == SplashStatus.initial || status == SplashStatus.loading;

  bool get isReady => status == SplashStatus.ready;

  bool get isCompleted => status == SplashStatus.completed;

  bool get hasFailure => status == SplashStatus.failure;

  /// Destination chosen after a successful startup read.
  String get nextRoute {
    if (!onboardingCompleted) {
      return RoutePaths.onboarding;
    }
    if (!authenticated) {
      return RoutePaths.login;
    }
    if (!locationSetupCompleted) {
      return RoutePaths.locationPermission;
    }
    return RoutePaths.home;
  }

  SplashState copyWith({
    SplashStatus? status,
    bool? onboardingCompleted,
    bool? authenticated,
    bool? locationSetupCompleted,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return SplashState(
      status: status ?? this.status,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      authenticated: authenticated ?? this.authenticated,
      locationSetupCompleted:
          locationSetupCompleted ?? this.locationSetupCompleted,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SplashState &&
        other.status == status &&
        other.onboardingCompleted == onboardingCompleted &&
        other.authenticated == authenticated &&
        other.locationSetupCompleted == locationSetupCompleted &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    status,
    onboardingCompleted,
    authenticated,
    locationSetupCompleted,
    failure?.runtimeType,
    failure?.message,
  );
}
