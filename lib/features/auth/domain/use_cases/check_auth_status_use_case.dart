import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

/// Reads whether a validated persisted session is available.
@injectable
class CheckAuthStatusUseCase {
  const CheckAuthStatusUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<bool>> call() async {
    final result = await _repository.currentSession();
    return result.fold(
      onFailure: ResultFailure.new,
      onSuccess: (session) => Success(session != null),
    );
  }
}
