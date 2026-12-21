import 'package:dio/dio.dart';

import '../config/app_config.dart';
import '../config/env_config.dart';
import 'auth_interceptor.dart';

/// Configures and exposes a shared [Dio] instance for API calls.
abstract final class DioClient {
  static Dio create(
    AppConfig config, {
    Future<String?> Function()? readAccessToken,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.apiBaseUrl,
        connectTimeout: config.connectTimeout,
        receiveTimeout: config.receiveTimeout,
        sendTimeout: config.sendTimeout,
        headers: const {
          Headers.acceptHeader: Headers.jsonContentType,
          Headers.contentTypeHeader: Headers.jsonContentType,
        },
      ),
    );

    if (readAccessToken != null) {
      dio.interceptors.add(AuthInterceptor(readAccessToken));
    }

    if (EnvConfig.enableNetworkLogging) {
      dio.interceptors.add(
        LogInterceptor(requestBody: false, responseBody: false, error: true),
      );
    }

    return dio;
  }
}
