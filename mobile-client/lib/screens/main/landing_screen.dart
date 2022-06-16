import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/auth_bloc/auth_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';

class LandingScreen extends StatelessWidget {
  static const routeName = "/";
  const LandingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final nav = BlocProvider.of<NavigatorBloc>(context);
    final auth = BlocProvider.of<AuthenticationBloc>(context);

    if (auth.state is AuthenticationAuthenticated) {
      nav.add(NavigateToMainEvent());
    }

    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () => nav.add(NavigateToLoginEvent()),
          child: const Text('Login'),
        ),
      ),
    );
  }
}
