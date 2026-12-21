import 'exceptions.dart';
import 'failures.dart';

/// Maps generic application exceptions to domain [Failure]s.
///
/// Intentionally free of Dio and other networking libraries.
abstract final class ErrorMapper {
  static Failure mapException(Object error) {
    if (error is Failure) {
      return error;
    }

    if (error is UnauthorizedException) {
      return UnauthorizedFailure(message: error.message);
    }

    if (error is ForbiddenException) {
      return ForbiddenFailure(message: error.message);
    }

    if (error is NetworkException) {
      return NetworkFailure(message: error.message);
    }

    if (error is ServerException) {
      return ServerFailure(
        message: error.message,
        statusCode: error.statusCode,
      );
    }

    if (error is CacheException) {
      return CacheFailure(message: error.message);
    }

    if (error is UnsupportedException) {
      return UnsupportedFailure(message: error.message);
    }

    if (error is ConfigurationException) {
      return ConfigurationFailure(message: error.message);
    }

    if (error is AppException) {
      return UnexpectedFailure(message: error.message);
    }

    return const UnexpectedFailure();
  }
}
