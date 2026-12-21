import 'package:injectable/injectable.dart';

import '../../../../core/utils/result.dart';
import '../entities/location_permission_status.dart';
import '../repositories/location_repository.dart';

/// Asks the platform for location access.
@injectable
class RequestLocationPermissionUseCase {
  const RequestLocationPermissionUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<LocationPermissionStatus>> call() {
    return _repository.requestPermission();
  }
}
