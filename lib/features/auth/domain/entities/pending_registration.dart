/// Registration details waiting for phone verification.
///
/// [password] is never persisted. It is held only in memory for the current
/// process so OTP completion can finish account creation after a cold start
/// requires the user to re-enter it.
final class PendingRegistration {
  const PendingRegistration({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.countryDialCode,
    this.password = '',
  });

  final String fullName;
  final String email;
  final String phone;
  final String countryDialCode;

  /// In-memory only. Empty after relaunch until the user re-enters it.
  final String password;

  String get displayPhone {
    final trimmed = phone.trim();
    if (trimmed.startsWith('+')) {
      return trimmed;
    }
    return '$countryDialCode $trimmed';
  }

  PendingRegistration copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? countryDialCode,
    String? password,
  }) {
    return PendingRegistration(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryDialCode: countryDialCode ?? this.countryDialCode,
      password: password ?? this.password,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PendingRegistration &&
        other.fullName == fullName &&
        other.email == email &&
        other.phone == phone &&
        other.countryDialCode == countryDialCode &&
        other.password == password;
  }

  @override
  int get hashCode =>
      Object.hash(fullName, email, phone, countryDialCode, password);
}
