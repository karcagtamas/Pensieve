import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/auth_bloc/auth_bloc.dart';
import 'package:pensieve/blocs/auth/login_bloc/login_bloc.dart';
import 'package:pensieve/components/auth/login_form.dart';
import 'package:pensieve/repositories/auth/auth_repository.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = "/auth";

  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => LoginBloc(
            authRepository: RepositoryProvider.of<AuthRepository>(context),
            authenticationBloc: BlocProvider.of<AuthenticationBloc>(context)),
        child: const LoginForm(),
      ),
    );
  }
}
