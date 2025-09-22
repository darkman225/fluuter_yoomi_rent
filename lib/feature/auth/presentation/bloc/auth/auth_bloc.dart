import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_yoomi_rent/feature/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_yoomi_rent/feature/auth/presentation/bloc/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthGoogleSignInRequested>(_loginWithGoogle);
  }
  Future<void> _loginWithGoogle(
    AuthEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      // Simulate a Google Sign-In process
      // await Future.delayed(Duration(seconds: 2));
      emit(AuthPhoneVerification());
    } catch (e) {
      emit(AuthFailure("Google Sign-In failed"));
    }
  }
}
