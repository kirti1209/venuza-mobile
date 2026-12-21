import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

/// Requests a new registration OTP.
@injectable
class ResendPhoneOtpUseCase {
  const ResendPhoneOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({required String phone}) {
    return _repository.resendPhoneOtp(phone: phone);
  }
}
