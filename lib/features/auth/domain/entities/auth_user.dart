/// Authenticated Venuza account.
final class AuthUser {
  const AuthUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
  });

  final String id;
  final String fullName;
  final String email;
  final String phone;

  @override
  bool operator ==(Object other) {
    return other is AuthUser &&
        other.id == id &&
        other.fullName == fullName &&
        other.email == email &&
        other.phone == phone;
  }

  @override
  int get hashCode => Object.hash(id, fullName, email, phone);
}
