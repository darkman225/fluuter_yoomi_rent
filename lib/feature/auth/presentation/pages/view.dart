import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_yoomi_rent/feature/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_yoomi_rent/feature/auth/presentation/bloc/auth/auth_state.dart';
import 'package:flutter_yoomi_rent/feature/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_yoomi_rent/feature/auth/presentation/pages/login.dart';

class AuthPageView extends StatefulWidget {
  const AuthPageView({super.key});

  @override
  State<AuthPageView> createState() => _AuthPageViewState();
}

class _AuthPageViewState extends State<AuthPageView> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is Authenticated) {
          return Container();
        } else {
          if (state is AuthSignUp) {
            return Container();
          } else {
            if (state is AuthPhoneVerification) {
              return Container();
            } else if (state is AuthOtpVerification) {
              return LoginPage();
            } else {
              return LoginPage();
            }
          }
        }
      },
    );
  }
}
