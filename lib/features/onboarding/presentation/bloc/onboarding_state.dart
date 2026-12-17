import '../../../../core/error/failures.dart';

/// Lifecycle of the onboarding experience.
enum OnboardingStatus {
  initial,
  loading,
  ready,
  completing,
  completed,
  failure,
}

/// Immutable onboarding presentation state.
final class OnboardingState {
  const OnboardingState({
    this.status = OnboardingStatus.initial,
    this.pageIndex = 0,
    this.pageCount = pageTotal,
    this.contentReady = false,
    this.failure,
  });

  static const int pageTotal = 3;

  final OnboardingStatus status;
  final int pageIndex;
  final int pageCount;
  final bool contentReady;
  final Failure? failure;

  bool get isLoading =>
      status == OnboardingStatus.initial || status == OnboardingStatus.loading;

  bool get isReady => status == OnboardingStatus.ready && contentReady;

  bool get isCompleting => status == OnboardingStatus.completing;

  bool get isCompleted => status == OnboardingStatus.completed;

  bool get hasFailure => failure != null;

  bool get hasLoadFailure =>
      status == OnboardingStatus.failure && !contentReady;

  bool get isLastPage => pageIndex >= pageCount - 1;

  OnboardingState copyWith({
    OnboardingStatus? status,
    int? pageIndex,
    int? pageCount,
    bool? contentReady,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return OnboardingState(
      status: status ?? this.status,
      pageIndex: pageIndex ?? this.pageIndex,
      pageCount: pageCount ?? this.pageCount,
      contentReady: contentReady ?? this.contentReady,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OnboardingState &&
        other.status == status &&
        other.pageIndex == pageIndex &&
        other.pageCount == pageCount &&
        other.contentReady == contentReady &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    status,
    pageIndex,
    pageCount,
    contentReady,
    failure?.runtimeType,
    failure?.message,
  );
}
