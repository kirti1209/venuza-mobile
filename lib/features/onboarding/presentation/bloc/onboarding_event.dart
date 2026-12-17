/// Events processed by [OnboardingBloc].
sealed class OnboardingEvent {
  const OnboardingEvent();
}

/// Loads whether onboarding should be shown.
final class OnboardingStarted extends OnboardingEvent {
  const OnboardingStarted();
}

/// Updates the visible onboarding page after a swipe or auto-advance.
final class OnboardingPageChanged extends OnboardingEvent {
  const OnboardingPageChanged(this.index);

  final int index;
}

/// Moves to the next page, or finishes onboarding on the last page.
final class OnboardingNextPressed extends OnboardingEvent {
  const OnboardingNextPressed();
}

/// Skips the remaining onboarding pages.
final class OnboardingSkipPressed extends OnboardingEvent {
  const OnboardingSkipPressed();
}

/// Advances to the next page from the auto-swipe timer.
final class OnboardingAutoAdvanced extends OnboardingEvent {
  const OnboardingAutoAdvanced();
}

/// Retries the failed onboarding status read or completion write.
final class OnboardingRetryPressed extends OnboardingEvent {
  const OnboardingRetryPressed();
}
