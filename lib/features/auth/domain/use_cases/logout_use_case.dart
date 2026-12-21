import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../../../location/domain/repositories/location_repository.dart';
import '../repositories/auth_repository.dart';

/// Signs the user out and clears auth + location setup state.
@injectable
class LogoutUseCase {
  const LogoutUseCase(this._authRepository, this._locationRepository);

  final AuthRepository _authRepository;
  final LocationRepository _locationRepository;

  Future<Result<void>> call() async {
    final auth = await _authRepository.clearAuthState();
    if (auth.isFailure) {
      return auth;
    }
    return _locationRepository.clearSetup();
  }
}
