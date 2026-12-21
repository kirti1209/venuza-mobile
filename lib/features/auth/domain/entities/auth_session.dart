import 'auth_user.dart';

/// Persisted authentication session returned after a successful sign-in.
final class AuthSession {
  const AuthSession({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  final String accessToken;
  final String refreshToken;
  final AuthUser user;

  @override
  bool operator ==(Object other) {
    return other is AuthSession &&
        other.accessToken == accessToken &&
        other.refreshToken == refreshToken &&
        other.user == user;
  }

  @override
  int get hashCode => Object.hash(accessToken, refreshToken, user);
}
