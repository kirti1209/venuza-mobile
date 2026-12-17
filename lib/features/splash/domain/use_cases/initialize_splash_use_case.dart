import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';

/// Performs splash startup work and enforces a minimum branded display time.
@injectable
class InitializeSplashUseCase {
  const InitializeSplashUseCase();

  Future<Result<void>> call({
    Duration minimumDuration = AppConstants.splashInitializationDuration,
  }) async {
    try {
      await Future<void>.delayed(minimumDuration);
      return const Success(null);
    } on Object {
      return const ResultFailure(UnexpectedFailure());
    }
  }
}
