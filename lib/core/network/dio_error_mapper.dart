import 'package:dio/dio.dart';

import '../error/error_mapper.dart';
import '../error/exceptions.dart';
import '../error/failures.dart';

/// Maps [DioException]s to domain [Failure]s.
///
/// Converts Dio errors into [AppException] subtypes, then reuses
/// [ErrorMapper] so HTTP and generic mapping stay in one place.
abstract final class DioErrorMapper {
  static Failure map(DioException error) {
    return ErrorMapper.mapException(toAppException(error));
  }

  /// Converts a [DioException] into a Dio-free [AppException].
  static AppException toAppException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return NetworkException(
          message: error.message ?? 'A network error occurred.',
          cause: error,
        );
      case DioExceptionType.badResponse:
        return _mapBadResponse(error);
      case DioExceptionType.cancel:
        return AppException(message: 'Request cancelled.', cause: error);
      case DioExceptionType.badCertificate:
        return const NetworkException(message: 'Invalid SSL certificate.');
      case DioExceptionType.unknown:
        return AppException(
          message: error.message ?? 'An unexpected error occurred.',
          cause: error,
        );
    }
  }

  static AppException _mapBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final message = error.message;

    if (statusCode == 401) {
      return UnauthorizedException(
        message: message ?? 'Unauthorized.',
        cause: error,
      );
    }

    if (statusCode == 403) {
      return ForbiddenException(message: message ?? 'Forbidden.', cause: error);
    }

    return ServerException(
      message: message ?? 'A server error occurred.',
      statusCode: statusCode,
      cause: error,
    );
  }
}
