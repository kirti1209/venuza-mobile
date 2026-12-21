import 'package:dio/dio.dart';

/// Attaches a Bearer access token when one is available.
///
/// Does not invent refresh endpoints. Callers supply a token reader that
/// returns the current access token or `null`.
final class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._readAccessToken);

  final Future<String?> Function() _readAccessToken;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _readAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
