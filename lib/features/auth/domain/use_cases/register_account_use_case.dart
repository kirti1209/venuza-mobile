import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../entities/pending_registration.dart';
import '../repositories/auth_repository.dart';

/// Starts account creation and stores the pending phone verification.
@injectable
class RegisterAccountUseCase {
  const RegisterAccountUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call(PendingRegistration registration) {
    return _repository.register(registration);
  }
}
