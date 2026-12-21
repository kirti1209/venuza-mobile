import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

/// Sets a new password after recovery-code verification.
@injectable
class ResetPasswordUseCase {
  const ResetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({
    required String identifier,
    required String code,
    required String newPassword,
  }) {
    return _repository.resetPassword(
      identifier: identifier,
      code: code,
      newPassword: newPassword,
    );
  }
}
