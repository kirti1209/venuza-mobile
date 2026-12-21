/// Domain-layer failure types returned by repositories / use cases.
///
/// Kept free of Flutter and Dio so the domain layer stays pure.
sealed class Failure {
  const Failure({required this.message});

  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'A network error occurred.'});
}

final class ServerFailure extends Failure {
  const ServerFailure({
    super.message = 'A server error occurred.',
    this.statusCode,
  });

  final int? statusCode;
}

final class CacheFailure extends Failure {
  const CacheFailure({super.message = 'A cache error occurred.'});
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.message = 'Unauthorized.'});
}

final class ForbiddenFailure extends Failure {
  const ForbiddenFailure({super.message = 'Forbidden.'});
}

final class UnsupportedFailure extends Failure {
  const UnsupportedFailure({super.message = 'This feature is not available.'});
}

final class ConfigurationFailure extends Failure {
  const ConfigurationFailure({
    super.message = 'Application configuration is incomplete.',
  });
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure({super.message = 'An unexpected error occurred.'});
}
