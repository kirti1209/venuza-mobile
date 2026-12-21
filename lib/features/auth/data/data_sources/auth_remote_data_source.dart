import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../domain/entities/auth_provider.dart';
import '../../domain/entities/pending_registration.dart';
import '../auth_endpoints.dart';
import '../models/auth_session_model.dart';

/// Remote authentication API backed by the shared [Dio] client.
abstract interface class AuthRemoteDataSource {
  Future<AuthSessionModel> login({
    required String identifier,
    required String password,
  });

  Future<void> register(PendingRegistration registration);

  Future<AuthSessionModel> verifyPhoneOtp({
    required String phone,
    required String otp,
  });

  Future<void> resendPhoneOtp({required String phone});

  Future<void> requestPasswordReset({required String identifier});

  Future<void> verifyPasswordResetCode({
    required String identifier,
    required String code,
  });

  Future<void> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  });

  Future<AuthSessionModel> signInWithProvider(AuthProvider provider);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<AuthSessionModel> login({
    required String identifier,
    required String password,
  }) {
    return _postSession(AuthEndpoints.login, {
      'identifier': identifier,
      'password': password,
    });
  }

  @override
  Future<void> register(PendingRegistration registration) {
    return _post(AuthEndpoints.register, {
      'fullName': registration.fullName,
      'email': registration.email,
      'phone': registration.phone,
      'countryDialCode': registration.countryDialCode,
      'password': registration.password,
    });
  }

  @override
  Future<AuthSessionModel> verifyPhoneOtp({
    required String phone,
    required String otp,
  }) {
    return _postSession(AuthEndpoints.verifyOtp, {'phone': phone, 'otp': otp});
  }

  @override
  Future<void> resendPhoneOtp({required String phone}) {
    return _post(AuthEndpoints.resendOtp, {'phone': phone});
  }

  @override
  Future<void> requestPasswordReset({required String identifier}) {
    return _post(AuthEndpoints.forgotPassword, {'identifier': identifier});
  }

  @override
  Future<void> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) {
    return _post(AuthEndpoints.verifyRecoveryCode, {
      'identifier': identifier,
      'code': code,
    });
  }

  @override
  Future<void> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) {
    return _post(AuthEndpoints.resetPassword, {
      'identifier': identifier,
      'code': code,
      'newPassword': newPassword,
    });
  }

  @override
  Future<AuthSessionModel> signInWithProvider(AuthProvider provider) {
    return _postSession(AuthEndpoints.social, {'provider': provider.name});
  }

  Future<AuthSessionModel> _postSession(
    String path,
    Map<String, dynamic> body,
  ) async {
    final data = await _post(path, body);
    if (data is! Map) {
      throw const ServerException(message: 'Invalid authentication response.');
    }
    return AuthSessionModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<Object?> _post(String path, Map<String, dynamic> body) async {
    try {
      final response = await _dio.post<Object?>(path, data: body);
      return response.data;
    } on DioException catch (error) {
      throw DioErrorMapper.toAppException(error);
    }
  }
}
