import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

/// Starts password recovery for an email or phone identifier.
@injectable
class RequestPasswordResetUseCase {
  const RequestPasswordResetUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({required String identifier}) {
    return _repository.requestPasswordReset(identifier: identifier);
  }
}
