import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/location_repository.dart';

/// Reads whether location setup has already been completed.
@injectable
class CheckLocationSetupUseCase {
  const CheckLocationSetupUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<bool>> call() => _repository.isSetupCompleted();
}
