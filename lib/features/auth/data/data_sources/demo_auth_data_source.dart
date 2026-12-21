import 'package:injectable/injectable.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/config/env_config.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/auth_provider.dart';
import '../../domain/entities/pending_registration.dart';
import '../../domain/validators/auth_validators.dart';
import '../models/auth_session_model.dart';
import '../models/auth_user_model.dart';
import '../models/pending_registration_model.dart';
import 'auth_local_data_source.dart';
import 'auth_remote_data_source.dart';

/// Local authentication used while the placeholder API host is unreachable.
///
/// Enabled **only** when:
/// 1. [EnvConfig] is explicitly `dev` (never for missing/unrecognized/staging/prod)
/// 2. The configured API base URL still points at a `*.example` placeholder host
///
/// Staging and production builds must never register or execute this path.
abstract interface class DemoAuthDataSource implements AuthRemoteDataSource {
  bool get isEnabled;

  /// Completes OTP with an in-memory password (never read from storage).
  Future<AuthSessionModel> verifyPhoneOtpWithPassword({
    required String phone,
    required String otp,
    required String password,
  });
}

@LazySingleton(as: DemoAuthDataSource)
class DemoAuthDataSourceImpl implements DemoAuthDataSource {
  DemoAuthDataSourceImpl(this._local, this._config);

  final AuthLocalDataSource _local;
  final AppConfig _config;

  /// Seed credentials live in code only. They are never written to storage.
  static const String _demoEmail = 'aarav.mehta@venuza.example';
  static const String _demoPhone = '+91 98450 12345';
  static const String _demoPassword = 'Venuza@2026';
  static const String _demoOtp = '123456';
  static const String _demoRecoveryCode = '482910';
  static const String _demoName = 'Aarav Mehta';
  static const String _demoUserId = 'demo-aarav';

  /// Process-memory passwords for accounts created during this run.
  final Map<String, String> _sessionPasswords = {_demoUserId: _demoPassword};

  @override
  bool get isEnabled =>
      EnvConfig.isDev && _config.apiBaseUrl.contains('.example');

  @override
  Future<AuthSessionModel> login({
    required String identifier,
    required String password,
  }) async {
    final user = await _findUser(identifier);
    if (user == null) {
      throw const UnauthorizedException(message: 'Invalid credentials.');
    }
    final id = user['id'] as String? ?? '';
    final expected = _sessionPasswords[id];
    if (expected == null || expected != password) {
      throw const UnauthorizedException(message: 'Invalid credentials.');
    }
    return _sessionFor(user);
  }

  @override
  Future<void> register(PendingRegistration registration) async {
    final existingEmail = await _findUser(registration.email);
    final existingPhone = await _findUser(registration.phone);
    if (existingEmail != null || existingPhone != null) {
      throw const ServerException(
        message: 'Account already exists.',
        statusCode: 409,
      );
    }
    await _local.savePendingRegistration(
      PendingRegistrationModel.fromEntity(registration),
    );
  }

  @override
  Future<AuthSessionModel> verifyPhoneOtp({
    required String phone,
    required String otp,
  }) {
    throw const UnsupportedException(
      message: 'Demo OTP verification requires an in-memory password.',
    );
  }

  @override
  Future<AuthSessionModel> verifyPhoneOtpWithPassword({
    required String phone,
    required String otp,
    required String password,
  }) async {
    final pending = await _local.readPendingRegistration();
    if (pending == null) {
      throw const UnauthorizedException(message: 'Invalid or expired OTP.');
    }
    if (!AuthValidators.phonesMatch(
      left: phone,
      right: pending.phone,
      leftDialCode: pending.countryDialCode,
      rightDialCode: pending.countryDialCode,
    )) {
      throw const UnauthorizedException(
        message: 'Phone number does not match the pending registration.',
      );
    }
    if (AuthValidators.digitsOnly(otp) != _demoOtp) {
      throw const UnauthorizedException(message: 'Invalid or expired OTP.');
    }
    if (password.isEmpty) {
      throw const UnauthorizedException(
        message: 'Password is required to complete registration.',
      );
    }

    final users = await _users();
    final id = 'user-${users.length + 1}';
    final record = <String, dynamic>{
      'id': id,
      'fullName': pending.fullName,
      'email': pending.email,
      'phone': pending.phone,
    };
    users.add(record);
    await _local.saveDemoUsers(users);
    _sessionPasswords[id] = password;
    await _local.clearPendingRegistration();
    return _sessionFor(record);
  }

  @override
  Future<void> resendPhoneOtp({required String phone}) async {
    final pending = await _local.readPendingRegistration();
    if (pending == null) {
      throw const ServerException(
        message: 'No pending registration.',
        statusCode: 404,
      );
    }
    if (!AuthValidators.phonesMatch(
      left: phone,
      right: pending.phone,
      leftDialCode: pending.countryDialCode,
      rightDialCode: pending.countryDialCode,
    )) {
      throw const UnauthorizedException(
        message: 'Phone number does not match the pending registration.',
      );
    }
  }

  @override
  Future<void> requestPasswordReset({required String identifier}) async {
    final user = await _findUser(identifier);
    if (user == null) {
      throw const ServerException(
        message: 'Account not found.',
        statusCode: 404,
      );
    }
    await _local.saveRecovery({
      'identifier': identifier.trim().toLowerCase(),
      'normalizedPhone': AuthValidators.normalizePhone(phone: identifier),
      'code': _demoRecoveryCode,
      'verified': false,
      'userId': user['id'],
    });
  }

  @override
  Future<void> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async {
    final recovery = await _local.readRecovery();
    if (!_recoveryMatches(recovery, identifier) ||
        AuthValidators.digitsOnly(code) != recovery?['code']) {
      throw const UnauthorizedException(
        message: 'Invalid or expired recovery code.',
      );
    }
    await _local.saveRecovery({...recovery!, 'verified': true});
  }

  @override
  Future<void> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {
    await verifyPasswordResetCode(identifier: identifier, code: code);
    final recovery = await _local.readRecovery();
    if (recovery == null || recovery['verified'] != true) {
      throw const UnauthorizedException(
        message: 'Invalid or expired recovery code.',
      );
    }
    final userId = recovery['userId'] as String?;
    if (userId == null || userId.isEmpty) {
      throw const ServerException(
        message: 'Account not found.',
        statusCode: 404,
      );
    }
    _sessionPasswords[userId] = newPassword;
    await _local.clearRecovery();
  }

  @override
  Future<AuthSessionModel> signInWithProvider(AuthProvider provider) {
    throw const UnsupportedException(
      message: 'Social sign-in is not available until provider OAuth is added.',
    );
  }

  Future<List<Map<String, dynamic>>> _users() async {
    final stored = await _local.readDemoUsers();
    if (stored.isNotEmpty) {
      return [
        for (final user in stored)
          {
            'id': user['id'],
            'fullName': user['fullName'],
            'email': user['email'],
            'phone': user['phone'],
          },
      ];
    }
    final seeded = <Map<String, dynamic>>[
      {
        'id': _demoUserId,
        'fullName': _demoName,
        'email': _demoEmail,
        'phone': _demoPhone,
      },
    ];
    await _local.saveDemoUsers(seeded);
    return [...seeded];
  }

  Future<Map<String, dynamic>?> _findUser(String identifier) async {
    final users = await _users();
    for (final user in users) {
      if (_matches(user, identifier)) {
        return user;
      }
    }
    return null;
  }

  bool _matches(Map<String, dynamic> user, String identifier) {
    final needle = identifier.trim().toLowerCase();
    final email = (user['email'] as String? ?? '').toLowerCase();
    if (email == needle) {
      return true;
    }
    return AuthValidators.phonesMatch(
      left: user['phone'] as String? ?? '',
      right: identifier,
    );
  }

  bool _recoveryMatches(Map<String, dynamic>? recovery, String identifier) {
    if (recovery == null) {
      return false;
    }
    final stored = (recovery['identifier'] as String? ?? '').toLowerCase();
    if (stored == identifier.trim().toLowerCase()) {
      return true;
    }
    final storedPhone = recovery['normalizedPhone'] as String? ?? '';
    final needlePhone = AuthValidators.normalizePhone(phone: identifier);
    return storedPhone.isNotEmpty && storedPhone == needlePhone;
  }

  AuthSessionModel _sessionFor(Map<String, dynamic> user) {
    return AuthSessionModel(
      accessToken: 'demo-access-${user['id']}',
      refreshToken: 'demo-refresh-${user['id']}',
      user: AuthUserModel(
        id: user['id'] as String? ?? '',
        fullName: user['fullName'] as String? ?? '',
        email: user['email'] as String? ?? '',
        phone: user['phone'] as String? ?? '',
      ),
    );
  }
}
