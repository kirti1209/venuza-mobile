import 'package:injectable/injectable.dart';

import '../../../core/router/auth_session_reader.dart';
import '../../../core/utils/result.dart';
import '../domain/use_cases/check_auth_status_use_case.dart';

/// Adapts the auth status use case to the router contract.
@LazySingleton(as: AuthSessionReader)
class AuthSessionReaderImpl implements AuthSessionReader {
  AuthSessionReaderImpl(this._checkAuthStatus);

  final CheckAuthStatusUseCase _checkAuthStatus;

  @override
  Future<Result<bool>> readAuthenticated() => _checkAuthStatus();
}
