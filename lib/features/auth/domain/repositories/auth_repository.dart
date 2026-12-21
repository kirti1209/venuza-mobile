import '../../../../core/utils/result.dart';
import '../entities/auth_provider.dart';
import '../entities/auth_session.dart';
import '../entities/pending_registration.dart';

/// Authentication contract used by use cases.
abstract interface class AuthRepository {
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  });

  Future<Result<void>> register(PendingRegistration registration);

  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  });

  Future<Result<void>> resendPhoneOtp({required String phone});

  Future<Result<void>> requestPasswordReset({required String identifier});

  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  });

  Future<Result<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  });

  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider);

  Future<Result<AuthSession?>> currentSession();

  Future<Result<PendingRegistration?>> pendingRegistration();

  Future<Result<void>> clearSession();

  /// Clears session, pending registration, recovery, and demo user records.
  Future<Result<void>> clearAuthState();
}
