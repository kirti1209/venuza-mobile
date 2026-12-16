import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/network/dio_error_mapper.dart';

DioException _badResponse({required int statusCode, String? message}) {
  return DioException(
    requestOptions: RequestOptions(path: '/test'),
    response: Response<dynamic>(
      requestOptions: RequestOptions(path: '/test'),
      statusCode: statusCode,
    ),
    type: DioExceptionType.badResponse,
    message: message,
  );
}

void main() {
  group('DioErrorMapper.map', () {
    test('maps HTTP 401 to UnauthorizedFailure', () {
      final failure = DioErrorMapper.map(
        _badResponse(statusCode: 401, message: 'Not authenticated.'),
      );

      expect(failure, isA<UnauthorizedFailure>());
      expect(failure.message, 'Not authenticated.');
    });

    test('maps HTTP 403 to ForbiddenFailure', () {
      final failure = DioErrorMapper.map(
        _badResponse(statusCode: 403, message: 'Not allowed.'),
      );

      expect(failure, isA<ForbiddenFailure>());
      expect(failure.message, 'Not allowed.');
    });

    test('maps other unsuccessful HTTP responses to ServerFailure', () {
      final failure = DioErrorMapper.map(
        _badResponse(statusCode: 500, message: 'Internal error.'),
      );

      expect(failure, isA<ServerFailure>());
      final serverFailure = failure as ServerFailure;
      expect(serverFailure.message, 'Internal error.');
      expect(serverFailure.statusCode, 500);
    });

    test('maps HTTP 404 to ServerFailure', () {
      final failure = DioErrorMapper.map(_badResponse(statusCode: 404));

      expect(failure, isA<ServerFailure>());
      final serverFailure = failure as ServerFailure;
      expect(serverFailure.statusCode, 404);
      expect(serverFailure.message, 'A server error occurred.');
    });

    test('maps connection timeout to NetworkFailure', () {
      final failure = DioErrorMapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/test'),
          type: DioExceptionType.connectionTimeout,
          message: 'Timed out.',
        ),
      );

      expect(failure, isA<NetworkFailure>());
      expect(failure.message, 'Timed out.');
    });
  });
}
