import 'package:injectable/injectable.dart';

import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/auth_provider.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/pending_registration.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_local_data_source.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../data_sources/demo_auth_data_source.dart';
import '../models/auth_session_model.dart';
import '../models/pending_registration_model.dart';
import '../pending_registration_secrets.dart';

/// Coordinates remote authentication, local session storage, and the
/// development-only placeholder fallback.
///
/// Demo fallback is restricted to **explicit** `dev` + `*.example` hosts, and
/// only for [NetworkException] / connectivity failures — never 401, 403,
/// validation, or other server errors.
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote, this._demo, this._local, this._secrets);

  final AuthRemoteDataSource _remote;
  final DemoAuthDataSource _demo;
  final AuthLocalDataSource _local;
  final PendingRegistrationSecrets _secrets;

  @override
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  }) {
    return _guard(() async {
      final session = await _withNetworkFallback(
        () => _remote.login(identifier: identifier, password: password),
        () => _demo.login(identifier: identifier, password: password),
      );
      await _local.saveSession(session);
      return session.toEntity();
    });
  }

  @override
  Future<Result<void>> register(PendingRegistration registration) {
    return _guard(() async {
      await _withNetworkFallback(
        () => _remote.register(registration),
        () => _demo.register(registration),
      );
      await _local.savePendingRegistration(
        PendingRegistrationModel.fromEntity(registration),
      );
      _secrets.store(registration.password);
    });
  }

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) {
    return _guard(() async {
      final pending = await _local.readPendingRegistration();
      if (pending == null) {
        throw const UnauthorizedException(
          message: 'No pending registration found.',
        );
      }
      final resolvedPassword = password.isNotEmpty
          ? password
          : (_secrets.password ?? '');
      if (resolvedPassword.isEmpty) {
        throw const UnauthorizedException(
          message: 'Password is required to complete registration.',
        );
      }

      final session = await _verifyOtpSession(
        phone: phone,
        otp: otp,
        password: resolvedPassword,
      );

      if (!session.isValid) {
        throw const ServerException(
          message: 'Invalid authentication response.',
        );
      }
      await _local.saveSession(session);
      await _local.clearPendingRegistration();
      _secrets.clear();
      return session.toEntity();
    });
  }

  @override
  Future<Result<void>> resendPhoneOtp({required String phone}) {
    return _guard(() {
      return _withNetworkFallback(
        () => _remote.resendPhoneOtp(phone: phone),
        () => _demo.resendPhoneOtp(phone: phone),
      );
    });
  }

  @override
  Future<Result<void>> requestPasswordReset({required String identifier}) {
    return _guard(() {
      return _withNetworkFallback(
        () => _remote.requestPasswordReset(identifier: identifier),
        () => _demo.requestPasswordReset(identifier: identifier),
      );
    });
  }

  @override
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) {
    return _guard(() {
      return _withNetworkFallback(
        () =>
            _remote.verifyPasswordResetCode(identifier: identifier, code: code),
        () => _demo.verifyPasswordResetCode(identifier: identifier, code: code),
      );
    });
  }

  @override
  Future<Result<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) {
    return _guard(() {
      return _withNetworkFallback(
        () => _remote.resetPassword(
          identifier: identifier,
          code: code,
          newPassword: newPassword,
        ),
        () => _demo.resetPassword(
          identifier: identifier,
          code: code,
          newPassword: newPassword,
        ),
      );
    });
  }

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) {
    return _guard(() async {
      throw const UnsupportedException(
        message:
            'Social sign-in is not available until provider OAuth is added.',
      );
    });
  }

  @override
  Future<Result<AuthSession?>> currentSession() {
    return _guard(() async {
      final session = await _local.readSession();
      return session?.toEntity();
    });
  }

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() {
    return _guard(() async {
      final pending = await _local.readPendingRegistration();
      if (pending == null) {
        return null;
      }
      return pending.toEntity(password: _secrets.password ?? '');
    });
  }

  @override
  Future<Result<void>> clearSession() {
    return _guard(() async {
      await _local.clearSession();
      _secrets.clear();
    });
  }

  @override
  Future<Result<void>> clearAuthState() {
    return _guard(() async {
      await _local.clearAuthState();
      _secrets.clear();
    });
  }

  Future<AuthSessionModel> _verifyOtpSession({
    required String phone,
    required String otp,
    required String password,
  }) async {
    if (_demo.isEnabled) {
      try {
        return await _remote.verifyPhoneOtp(phone: phone, otp: otp);
      } on NetworkException {
        return _demo.verifyPhoneOtpWithPassword(
          phone: phone,
          otp: otp,
          password: password,
        );
      }
    }
    return _remote.verifyPhoneOtp(phone: phone, otp: otp);
  }

  /// Falls back to demo only for connectivity failures in explicit dev mode.
  Future<T> _withNetworkFallback<T>(
    Future<T> Function() remote,
    Future<T> Function() demo,
  ) async {
    try {
      return await remote();
    } on NetworkException {
      if (_demo.isEnabled) {
        return demo();
      }
      rethrow;
    }
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on AppException catch (error) {
      return ResultFailure(_mapAuthException(error));
    } on Object catch (error) {
      return ResultFailure(ErrorMapper.mapException(error));
    }
  }

  Failure _mapAuthException(AppException error) {
    if (error is ServerException && error.statusCode == 409) {
      return ServerFailure(message: error.message, statusCode: 409);
    }
    if (error is ServerException && error.statusCode == 404) {
      return ServerFailure(message: error.message, statusCode: 404);
    }
    return ErrorMapper.mapException(error);
  }
}
