import 'package:injectable/injectable.dart';

import '../../../core/router/location_setup_reader.dart';
import '../../../core/utils/result.dart';
import '../domain/use_cases/check_location_setup_use_case.dart';

/// Adapts the location setup use case to the router contract.
@LazySingleton(as: LocationSetupReader)
class LocationSetupReaderImpl implements LocationSetupReader {
  LocationSetupReaderImpl(this._checkLocationSetup);

  final CheckLocationSetupUseCase _checkLocationSetup;

  @override
  Future<Result<bool>> readCompleted() => _checkLocationSetup();
}
