import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/location_repository.dart';

/// Persists the chosen city and marks location setup complete.
@injectable
class CompleteLocationSetupUseCase {
  const CompleteLocationSetupUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<void>> call({
    required String cityId,
    required bool permissionGranted,
  }) async {
    final saved = await _repository.saveSelectedCity(cityId);
    if (saved.isFailure) {
      return saved;
    }
    return _repository.completeSetup(permissionGranted: permissionGranted);
  }
}
