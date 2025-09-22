abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {}

class LoginFailure extends LoginState {
  final String error;

  LoginFailure(this.error);
}



class LoginLoggedOut extends LoginState {}

class LoginPasswordReset extends LoginState {}

class LoginPasswordResetEmailSent extends LoginState {}

class LoginPasswordResetFailure extends LoginState {
  final String error;

  LoginPasswordResetFailure(this.error);
}

class LoginPasswordResetSuccess extends LoginState {}
