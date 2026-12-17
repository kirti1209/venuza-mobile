import 'package:injectable/injectable.dart';

import '../../../core/router/onboarding_completion_reader.dart';
import '../../../core/utils/result.dart';
import '../domain/use_cases/check_onboarding_status_use_case.dart';

/// Adapts the onboarding status use case to the router contract.
@LazySingleton(as: OnboardingCompletionReader)
class OnboardingCompletionReaderImpl implements OnboardingCompletionReader {
  OnboardingCompletionReaderImpl(this._checkOnboardingStatus);

  final CheckOnboardingStatusUseCase _checkOnboardingStatus;

  @override
  Future<Result<bool>> readCompleted() => _checkOnboardingStatus();
}
