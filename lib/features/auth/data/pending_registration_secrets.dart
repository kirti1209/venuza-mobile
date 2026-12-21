import 'package:injectable/injectable.dart';

/// Process-memory holder for the registration password.
///
/// Never written to secure storage. Cleared on logout and after OTP success.
@LazySingleton()
class PendingRegistrationSecrets {
  String? _password;

  String? get password => _password;

  bool get hasPassword => _password != null && _password!.isNotEmpty;

  void store(String password) {
    _password = password;
  }

  void clear() {
    _password = null;
  }
}
