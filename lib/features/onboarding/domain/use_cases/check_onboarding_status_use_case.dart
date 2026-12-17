import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/onboarding_repository.dart';

/// Reads whether the user has already finished onboarding.
@injectable
class CheckOnboardingStatusUseCase {
  const CheckOnboardingStatusUseCase(this._repository);

  final OnboardingRepository _repository;

  Future<Result<bool>> call() => _repository.isCompleted();
}
