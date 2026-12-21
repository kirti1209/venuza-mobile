import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../entities/pending_registration.dart';
import '../repositories/auth_repository.dart';

/// Reads registration details waiting for phone verification.
@injectable
class GetPendingRegistrationUseCase {
  const GetPendingRegistrationUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<PendingRegistration?>> call() {
    return _repository.pendingRegistration();
  }
}
