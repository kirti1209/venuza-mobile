import '../../../../core/utils/result.dart';

/// Persistence contract for the first-run onboarding flag.
abstract interface class OnboardingRepository {
  Future<Result<bool>> isCompleted();

  Future<Result<void>> complete();
}
