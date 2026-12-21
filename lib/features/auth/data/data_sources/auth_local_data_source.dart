import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../models/auth_session_model.dart';
import '../models/pending_registration_model.dart';

/// Persists session, pending registration, and recovery state.
abstract interface class AuthLocalDataSource {
  Future<void> saveSession(AuthSessionModel session);

  Future<AuthSessionModel?> readSession();

  Future<void> clearSession();

  Future<void> savePendingRegistration(PendingRegistrationModel registration);

  Future<PendingRegistrationModel?> readPendingRegistration();

  Future<void> clearPendingRegistration();

  Future<void> saveDemoUsers(List<Map<String, dynamic>> users);

  Future<List<Map<String, dynamic>>> readDemoUsers();

  Future<void> clearDemoUsers();

  Future<void> saveRecovery(Map<String, dynamic> recovery);

  Future<Map<String, dynamic>?> readRecovery();

  Future<void> clearRecovery();

  /// Clears session, pending registration, recovery, and demo users.
  Future<void> clearAuthState();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._storage);

  final SecureStorageService _storage;

  @override
  Future<void> saveSession(AuthSessionModel session) {
    return _writeJson(AppConstants.authSessionKey, session.toJson());
  }

  @override
  Future<AuthSessionModel?> readSession() async {
    final json = await _readJson(AppConstants.authSessionKey);
    if (json == null) {
      return null;
    }
    final session = AuthSessionModel.fromJson(json);
    if (!session.isValid) {
      await clearSession();
      return null;
    }
    return session;
  }

  @override
  Future<void> clearSession() {
    return _storage.delete(key: AppConstants.authSessionKey);
  }

  @override
  Future<void> savePendingRegistration(PendingRegistrationModel registration) {
    return _writeJson(
      AppConstants.authPendingRegistrationKey,
      registration.toJson(),
    );
  }

  @override
  Future<PendingRegistrationModel?> readPendingRegistration() async {
    final json = await _readJson(AppConstants.authPendingRegistrationKey);
    if (json == null) {
      return null;
    }
    return PendingRegistrationModel.fromJson(json);
  }

  @override
  Future<void> clearPendingRegistration() {
    return _storage.delete(key: AppConstants.authPendingRegistrationKey);
  }

  @override
  Future<void> saveDemoUsers(List<Map<String, dynamic>> users) {
    final sanitized = [
      for (final user in users)
        {
          'id': user['id'],
          'fullName': user['fullName'],
          'email': user['email'],
          'phone': user['phone'],
        },
    ];
    return _storage.write(
      key: AppConstants.authDemoUsersKey,
      value: jsonEncode(sanitized),
    );
  }

  @override
  Future<List<Map<String, dynamic>>> readDemoUsers() async {
    try {
      final raw = await _storage.read(key: AppConstants.authDemoUsersKey);
      if (raw == null || raw.isEmpty) {
        return const [];
      }
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        return const [];
      }
      return decoded
          .whereType<Map>()
          .map((user) {
            final map = Map<String, dynamic>.from(user);
            map.remove('password');
            return map;
          })
          .toList(growable: false);
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }

  @override
  Future<void> clearDemoUsers() {
    return _storage.delete(key: AppConstants.authDemoUsersKey);
  }

  @override
  Future<void> saveRecovery(Map<String, dynamic> recovery) {
    return _writeJson(AppConstants.authRecoveryKey, recovery);
  }

  @override
  Future<Map<String, dynamic>?> readRecovery() {
    return _readJson(AppConstants.authRecoveryKey);
  }

  @override
  Future<void> clearRecovery() {
    return _storage.delete(key: AppConstants.authRecoveryKey);
  }

  @override
  Future<void> clearAuthState() async {
    await clearSession();
    await clearPendingRegistration();
    await clearRecovery();
    await clearDemoUsers();
  }

  Future<void> _writeJson(String key, Map<String, dynamic> value) async {
    try {
      await _storage.write(key: key, value: jsonEncode(value));
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }

  Future<Map<String, dynamic>?> _readJson(String key) async {
    try {
      final raw = await _storage.read(key: key);
      if (raw == null || raw.isEmpty) {
        return null;
      }
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
      return null;
    } on CacheException {
      rethrow;
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }
}
