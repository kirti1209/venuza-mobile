import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/logout_use_case.dart';
import 'package:venuza/features/location/domain/entities/location_permission_status.dart';
import 'package:venuza/features/location/domain/repositories/location_repository.dart';

class _AuthRepository implements AuthRepository {
  bool cleared = false;

  @override
  Future<Result<void>> clearAuthState() async {
    cleared = true;
    return const Success(null);
  }

  @override
  Future<Result<void>> clearSession() async => const Success(null);

  @override
  Future<Result<AuthSession?>> currentSession() async => const Success(null);

  @override
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  }) async => throw UnimplementedError();

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() async =>
      const Success(null);

  @override
  Future<Result<void>> register(PendingRegistration registration) async =>
      const Success(null);

  @override
  Future<Result<void>> requestPasswordReset({
    required String identifier,
  }) async => const Success(null);

  @override
  Future<Result<void>> resendPhoneOtp({required String phone}) async =>
      const Success(null);

  @override
  Future<Result<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) async =>
      throw UnimplementedError();

  @override
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) async => throw UnimplementedError();
}

class _LocationRepository implements LocationRepository {
  bool cleared = false;

  @override
  Future<Result<void>> clearSetup() async {
    cleared = true;
    return const Success(null);
  }

  @override
  Future<Result<void>> completeSetup({required bool permissionGranted}) async =>
      const Success(null);

  @override
  Future<Result<bool>> isSetupCompleted() async => const Success(false);

  @override
  Future<Result<LocationPermissionStatus>> requestPermission() async =>
      const Success(LocationPermissionStatus.denied);

  @override
  Future<Result<void>> saveSelectedCity(String cityId) async =>
      const Success(null);

  @override
  Future<Result<String?>> selectedCity() async => const Success(null);
}

void main() {
  test('logout clears auth and location setup state', () async {
    final auth = _AuthRepository();
    final location = _LocationRepository();
    final result = await LogoutUseCase(auth, location)();

    expect(result.isSuccess, isTrue);
    expect(auth.cleared, isTrue);
    expect(location.cleared, isTrue);
  });
}
