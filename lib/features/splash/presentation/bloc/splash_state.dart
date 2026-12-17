import '../../../../core/error/failures.dart';

/// Lifecycle of the splash experience.
enum SplashStatus { initial, loading, ready, failure, completed }

/// Immutable splash presentation state.
final class SplashState {
  const SplashState({
    this.status = SplashStatus.initial,
    this.onboardingCompleted = false,
    this.failure,
  });

  const SplashState.initial() : this();

  final SplashStatus status;
  final bool onboardingCompleted;
  final Failure? failure;

  bool get isLoading =>
      status == SplashStatus.initial || status == SplashStatus.loading;

  bool get isReady => status == SplashStatus.ready;

  bool get isCompleted => status == SplashStatus.completed;

  bool get hasFailure => status == SplashStatus.failure;

  SplashState copyWith({
    SplashStatus? status,
    bool? onboardingCompleted,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return SplashState(
      status: status ?? this.status,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SplashState &&
        other.status == status &&
        other.onboardingCompleted == onboardingCompleted &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    status,
    onboardingCompleted,
    failure?.runtimeType,
    failure?.message,
  );
}
