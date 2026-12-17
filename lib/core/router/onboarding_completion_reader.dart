import '../utils/result.dart';

/// Reads whether first-run onboarding has already been completed.
///
/// The router depends on this contract so core stays independent of the
/// onboarding feature implementation.
abstract interface class OnboardingCompletionReader {
  Future<Result<bool>> readCompleted();
}
