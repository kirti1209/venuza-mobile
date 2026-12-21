/// Thrown by data sources when a remote or local operation fails.
class AppException implements Exception {
  const AppException({required this.message, this.statusCode, this.cause});

  final String message;
  final int? statusCode;
  final Object? cause;

  @override
  String toString() =>
      'AppException(message: $message, statusCode: $statusCode, cause: $cause)';
}

class NetworkException extends AppException {
  const NetworkException({
    super.message = 'A network error occurred.',
    super.statusCode,
    super.cause,
  });
}

class ServerException extends AppException {
  const ServerException({
    super.message = 'A server error occurred.',
    super.statusCode,
    super.cause,
  });
}

class CacheException extends AppException {
  const CacheException({
    super.message = 'A cache error occurred.',
    super.cause,
  });
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'Unauthorized.',
    super.statusCode = 401,
    super.cause,
  });
}

class ForbiddenException extends AppException {
  const ForbiddenException({
    super.message = 'Forbidden.',
    super.statusCode = 403,
    super.cause,
  });
}

/// Raised when a feature is intentionally unavailable in this build.
class UnsupportedException extends AppException {
  const UnsupportedException({
    super.message = 'This feature is not available.',
    super.cause,
  });
}

/// Raised when runtime configuration is missing or invalid.
class ConfigurationException extends AppException {
  const ConfigurationException({
    super.message = 'Application configuration is incomplete.',
    super.cause,
  });
}
