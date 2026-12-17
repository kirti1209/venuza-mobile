import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../core/utils/result.dart';
import '../../domain/repositories/onboarding_repository.dart';

/// Stores onboarding completion in secure local storage.
@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._storage);

  final SecureStorageService _storage;

  static const String _completedValue = 'true';

  @override
  Future<Result<bool>> isCompleted() async {
    try {
      final value = await _storage.read(
        key: AppConstants.onboardingCompletedKey,
      );
      return Success(value == _completedValue);
    } on Object {
      return const ResultFailure(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> complete() async {
    try {
      await _storage.write(
        key: AppConstants.onboardingCompletedKey,
        value: _completedValue,
      );
      return const Success(null);
    } on Object {
      return const ResultFailure(UnexpectedFailure());
    }
  }
}
