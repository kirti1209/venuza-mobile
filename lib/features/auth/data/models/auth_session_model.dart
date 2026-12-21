import '../../domain/entities/auth_session.dart';
import 'auth_user_model.dart';

/// JSON mapping for [AuthSession].
final class AuthSessionModel {
  const AuthSessionModel({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    return AuthSessionModel(
      accessToken: json['accessToken'] as String? ?? '',
      refreshToken: json['refreshToken'] as String? ?? '',
      user: AuthUserModel.fromJson(
        userJson is Map<String, dynamic>
            ? userJson
            : Map<String, dynamic>.from(userJson as Map? ?? const {}),
      ),
    );
  }

  factory AuthSessionModel.fromEntity(AuthSession session) {
    return AuthSessionModel(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
      user: AuthUserModel.fromEntity(session.user),
    );
  }

  final String accessToken;
  final String refreshToken;
  final AuthUserModel user;

  /// Whether this session has the minimum fields required to authenticate.
  bool get isValid {
    if (accessToken.trim().isEmpty) {
      return false;
    }
    if (user.id.trim().isEmpty) {
      return false;
    }
    final hasContact =
        user.email.trim().isNotEmpty || user.phone.trim().isNotEmpty;
    return hasContact;
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'user': user.toJson(),
    };
  }

  AuthSession toEntity() {
    return AuthSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      user: user.toEntity(),
    );
  }
}
