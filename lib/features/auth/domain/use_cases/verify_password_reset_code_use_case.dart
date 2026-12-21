import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

/// Confirms the password-recovery code.
@injectable
class VerifyPasswordResetCodeUseCase {
  const VerifyPasswordResetCodeUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({
    required String identifier,
    required String code,
  }) {
    return _repository.verifyPasswordResetCode(
      identifier: identifier,
      code: code,
    );
  }
}
