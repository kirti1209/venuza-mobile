import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../config/app_config.dart';
import '../constants/app_constants.dart';
import '../network/dio_client.dart';
import '../storage/secure_storage_service.dart';

/// Registers third-party and factory-based dependencies with GetIt.
@module
abstract class RegisterModule {
  @lazySingleton
  AppConfig get appConfig => AppConfig.fromEnvironment();

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  @lazySingleton
  Dio dio(AppConfig config, SecureStorageService storage) {
    return DioClient.create(
      config,
      readAccessToken: () => _readAccessToken(storage),
    );
  }
}

Future<String?> _readAccessToken(SecureStorageService storage) async {
  try {
    final raw = await storage.read(key: AppConstants.authSessionKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw);
    if (decoded is! Map) {
      return null;
    }
    final token = decoded['accessToken'];
    if (token is! String || token.isEmpty) {
      return null;
    }
    return token;
  } on Object {
    return null;
  }
}
