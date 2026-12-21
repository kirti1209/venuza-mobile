import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/storage/secure_storage_service.dart';

/// Persists location-setup flags and the selected city.
abstract interface class LocationLocalDataSource {
  Future<void> saveSelectedCity(String cityId);

  Future<String?> selectedCity();

  Future<void> completeSetup({required bool permissionGranted});

  Future<bool> isSetupCompleted();

  Future<void> clearSetup();
}

@LazySingleton(as: LocationLocalDataSource)
class LocationLocalDataSourceImpl implements LocationLocalDataSource {
  LocationLocalDataSourceImpl(this._storage);

  final SecureStorageService _storage;

  static const String _trueValue = 'true';
  static const String _falseValue = 'false';

  @override
  Future<void> saveSelectedCity(String cityId) async {
    try {
      await _storage.write(key: AppConstants.selectedCityKey, value: cityId);
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }

  @override
  Future<String?> selectedCity() async {
    try {
      return _storage.read(key: AppConstants.selectedCityKey);
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }

  @override
  Future<void> completeSetup({required bool permissionGranted}) async {
    try {
      await _storage.write(
        key: AppConstants.locationSetupCompletedKey,
        value: _trueValue,
      );
      await _storage.write(
        key: AppConstants.locationPermissionGrantedKey,
        value: permissionGranted ? _trueValue : _falseValue,
      );
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }

  @override
  Future<bool> isSetupCompleted() async {
    try {
      final value = await _storage.read(
        key: AppConstants.locationSetupCompletedKey,
      );
      return value == _trueValue;
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }

  @override
  Future<void> clearSetup() async {
    try {
      await _storage.delete(key: AppConstants.locationSetupCompletedKey);
      await _storage.delete(key: AppConstants.selectedCityKey);
      await _storage.delete(key: AppConstants.locationPermissionGrantedKey);
    } on Object catch (error) {
      throw CacheException(cause: error);
    }
  }
}
