abstract class AuthEvent {}

class AuthCheckStatus extends AuthEvent {}

class AuthSignInRequested extends AuthEvent {
  final String email;
  final String password;

  AuthSignInRequested(this.email, this.password);
}

class AuthGoogleSignInRequested extends AuthEvent {}

class AuthSignUpRequested extends AuthEvent {
  final String email;
  final String password;

  AuthSignUpRequested(this.email, this.password);
}

class AuthSignOutRequested extends AuthEvent {}

class AuthPasswordResetRequested extends AuthEvent {
  final String email;

  AuthPasswordResetRequested(this.email);
}

class AuthPasswordResetConfirmed extends AuthEvent {
  final String email;
  final String newPassword;
  final String resetToken;

  AuthPasswordResetConfirmed(this.email, this.newPassword, this.resetToken);
}

class AuthPasswordResetOtpSent extends AuthEvent {
  final String phoneNumber;

  AuthPasswordResetOtpSent(this.phoneNumber);
}
