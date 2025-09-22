abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthFailure extends Unauthenticated {
  final String error;
  AuthFailure(this.error);
}

class Authenticated extends AuthState {}

class Unauthenticated extends AuthState {}

class AuthSignIn extends Unauthenticated {}

class AuthSignUp extends Unauthenticated {}

class AuthPhoneVerification extends Unauthenticated {}

class AuthOtpVerification extends Unauthenticated {}

class AuthIdentityVerification extends AuthSignUp {}
