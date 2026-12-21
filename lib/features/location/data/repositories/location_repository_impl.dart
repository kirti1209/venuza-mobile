import 'package:injectable/injectable.dart';

import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/location_permission_status.dart';
import '../../domain/repositories/location_repository.dart';
import '../data_sources/location_local_data_source.dart';
import '../data_sources/location_permission_gateway.dart';

/// Coordinates permission requests and local location-setup persistence.
@LazySingleton(as: LocationRepository)
class LocationRepositoryImpl implements LocationRepository {
  LocationRepositoryImpl(this._local, this._gateway);

  final LocationLocalDataSource _local;
  final LocationPermissionGateway _gateway;

  @override
  Future<Result<LocationPermissionStatus>> requestPermission() async {
    try {
      return Success(await _gateway.request());
    } on AppException catch (error) {
      return ResultFailure(ErrorMapper.mapException(error));
    } on Object catch (error) {
      return ResultFailure(ErrorMapper.mapException(error));
    }
  }

  @override
  Future<Result<void>> saveSelectedCity(String cityId) {
    return _guard(() => _local.saveSelectedCity(cityId));
  }

  @override
  Future<Result<String?>> selectedCity() {
    return _guard(_local.selectedCity);
  }

  @override
  Future<Result<void>> completeSetup({required bool permissionGranted}) {
    return _guard(
      () => _local.completeSetup(permissionGranted: permissionGranted),
    );
  }

  @override
  Future<Result<bool>> isSetupCompleted() {
    return _guard(_local.isSetupCompleted);
  }

  @override
  Future<Result<void>> clearSetup() {
    return _guard(_local.clearSetup);
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on AppException catch (error) {
      return ResultFailure(ErrorMapper.mapException(error));
    } on Object {
      return const ResultFailure(UnexpectedFailure());
    }
  }
}
