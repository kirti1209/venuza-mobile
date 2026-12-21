import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../entities/auth_provider.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

/// Attempts provider sign-in. Unavailable until real OAuth is integrated.
@injectable
class SignInWithProviderUseCase {
  const SignInWithProviderUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthSession>> call(AuthProvider provider) {
    return _repository.signInWithProvider(provider);
  }
}
