import '../../domain/entities/pending_registration.dart';

/// JSON mapping for [PendingRegistration].
///
/// Passwords are intentionally excluded from persistence.
final class PendingRegistrationModel {
  const PendingRegistrationModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.countryDialCode,
  });

  factory PendingRegistrationModel.fromJson(Map<String, dynamic> json) {
    return PendingRegistrationModel(
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      countryDialCode: json['countryDialCode'] as String? ?? '',
    );
  }

  factory PendingRegistrationModel.fromEntity(
    PendingRegistration registration,
  ) {
    return PendingRegistrationModel(
      fullName: registration.fullName,
      email: registration.email,
      phone: registration.phone,
      countryDialCode: registration.countryDialCode,
    );
  }

  final String fullName;
  final String email;
  final String phone;
  final String countryDialCode;

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'countryDialCode': countryDialCode,
    };
  }

  PendingRegistration toEntity({String password = ''}) {
    return PendingRegistration(
      fullName: fullName,
      email: email,
      phone: phone,
      countryDialCode: countryDialCode,
      password: password,
    );
  }
}
