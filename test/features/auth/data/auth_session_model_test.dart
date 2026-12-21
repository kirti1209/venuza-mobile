import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/features/auth/data/models/auth_session_model.dart';
import 'package:venuza/features/auth/data/models/auth_user_model.dart';

void main() {
  test('rejects empty tokens and incomplete users', () {
    expect(
      const AuthSessionModel(
        accessToken: '',
        refreshToken: 'r',
        user: AuthUserModel(
          id: '1',
          fullName: 'Aarav',
          email: 'a@venuza.example',
          phone: '',
        ),
      ).isValid,
      isFalse,
    );
    expect(
      const AuthSessionModel(
        accessToken: 'token',
        refreshToken: 'r',
        user: AuthUserModel(
          id: '',
          fullName: 'Aarav',
          email: 'a@venuza.example',
          phone: '',
        ),
      ).isValid,
      isFalse,
    );
    expect(
      const AuthSessionModel(
        accessToken: 'token',
        refreshToken: 'r',
        user: AuthUserModel(id: '1', fullName: 'Aarav', email: '', phone: ''),
      ).isValid,
      isFalse,
    );
  });

  test('accepts a session with token, id, and contact', () {
    expect(
      const AuthSessionModel(
        accessToken: 'token',
        refreshToken: 'r',
        user: AuthUserModel(
          id: '1',
          fullName: 'Aarav',
          email: 'a@venuza.example',
          phone: '',
        ),
      ).isValid,
      isTrue,
    );
  });
}
