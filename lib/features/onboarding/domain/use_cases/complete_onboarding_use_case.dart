import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/onboarding_repository.dart';

/// Marks onboarding as finished so later launches skip it.
@injectable
class CompleteOnboardingUseCase {
  const CompleteOnboardingUseCase(this._repository);

  final OnboardingRepository _repository;

  Future<Result<void>> call() => _repository.complete();
}
