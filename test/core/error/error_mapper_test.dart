import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/error_mapper.dart';
import 'package:venuza/core/error/exceptions.dart';
import 'package:venuza/core/error/failures.dart';

void main() {
  group('ErrorMapper.mapException', () {
    test('maps UnauthorizedException to UnauthorizedFailure', () {
      final failure = ErrorMapper.mapException(
        const UnauthorizedException(message: 'Token expired.'),
      );

      expect(failure, isA<UnauthorizedFailure>());
      expect(failure.message, 'Token expired.');
    });

    test('maps ForbiddenException to ForbiddenFailure', () {
      final failure = ErrorMapper.mapException(
        const ForbiddenException(message: 'Access denied.'),
      );

      expect(failure, isA<ForbiddenFailure>());
      expect(failure.message, 'Access denied.');
    });

    test('maps NetworkException to NetworkFailure', () {
      final failure = ErrorMapper.mapException(
        const NetworkException(message: 'Offline.'),
      );

      expect(failure, isA<NetworkFailure>());
      expect(failure.message, 'Offline.');
    });

    test('maps ServerException to ServerFailure with status code', () {
      final failure = ErrorMapper.mapException(
        const ServerException(message: 'Boom.', statusCode: 500),
      );

      expect(failure, isA<ServerFailure>());
      final serverFailure = failure as ServerFailure;
      expect(serverFailure.message, 'Boom.');
      expect(serverFailure.statusCode, 500);
    });

    test('maps CacheException to CacheFailure', () {
      final failure = ErrorMapper.mapException(
        const CacheException(message: 'Cache miss.'),
      );

      expect(failure, isA<CacheFailure>());
      expect(failure.message, 'Cache miss.');
    });

    test('maps generic AppException to UnexpectedFailure', () {
      final failure = ErrorMapper.mapException(
        const AppException(message: 'Something went wrong.'),
      );

      expect(failure, isA<UnexpectedFailure>());
      expect(failure.message, 'Something went wrong.');
    });

    test('passes through existing Failure instances', () {
      const original = NetworkFailure(message: 'Already mapped.');
      final failure = ErrorMapper.mapException(original);

      expect(identical(failure, original), isTrue);
    });

    test('maps unknown objects to UnexpectedFailure', () {
      final failure = ErrorMapper.mapException(Exception('raw'));

      expect(failure, isA<UnexpectedFailure>());
      expect(failure.message, 'An unexpected error occurred.');
    });
  });
}
