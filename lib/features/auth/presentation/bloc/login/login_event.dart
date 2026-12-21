import '../../../domain/entities/auth_provider.dart';

/// Events processed by [LoginBloc].
sealed class LoginEvent {
  const LoginEvent();
}

final class LoginIdentifierChanged extends LoginEvent {
  const LoginIdentifierChanged(this.identifier);

  final String identifier;
}

final class LoginPasswordChanged extends LoginEvent {
  const LoginPasswordChanged(this.password);

  final String password;
}

final class LoginPasswordVisibilityToggled extends LoginEvent {
  const LoginPasswordVisibilityToggled();
}

final class LoginSubmitted extends LoginEvent {
  const LoginSubmitted();
}

final class LoginProviderPressed extends LoginEvent {
  const LoginProviderPressed(this.provider);

  final AuthProvider provider;
}
