import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

/// Confirms the registration OTP and creates a session.
@injectable
class VerifyPhoneOtpUseCase {
  const VerifyPhoneOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthSession>> call({
    required String phone,
    required String otp,
    required String password,
  }) {
    return _repository.verifyPhoneOtp(
      phone: phone,
      otp: otp,
      password: password,
    );
  }
}
