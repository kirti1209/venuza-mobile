/// Events processed by [SplashBloc].
sealed class SplashEvent {
  const SplashEvent();
}

/// Starts splash initialization.
final class SplashStarted extends SplashEvent {
  const SplashStarted();
}
