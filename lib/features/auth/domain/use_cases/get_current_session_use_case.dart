import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

/// Reads the persisted authentication session, if any.
@injectable
class GetCurrentSessionUseCase {
  const GetCurrentSessionUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthSession?>> call() => _repository.currentSession();
}
