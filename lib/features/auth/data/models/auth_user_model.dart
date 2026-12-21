import '../../domain/entities/auth_user.dart';

/// JSON mapping for [AuthUser].
final class AuthUserModel {
  const AuthUserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      id: json['id'] as String? ?? '',
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
    );
  }

  factory AuthUserModel.fromEntity(AuthUser user) {
    return AuthUserModel(
      id: user.id,
      fullName: user.fullName,
      email: user.email,
      phone: user.phone,
    );
  }

  final String id;
  final String fullName;
  final String email;
  final String phone;

  Map<String, dynamic> toJson() {
    return {'id': id, 'fullName': fullName, 'email': email, 'phone': phone};
  }

  AuthUser toEntity() {
    return AuthUser(id: id, fullName: fullName, email: email, phone: phone);
  }
}
