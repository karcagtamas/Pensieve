import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/login_bloc/login_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/components/auth/auth_form.dart';
import 'package:pensieve/components/common/inputs/basic_input.dart';
import 'package:pensieve/helpers/snackbar.helper.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({Key? key}) : super(key: key);

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _onLoginButtonPressed() {
      BlocProvider.of<LoginBloc>(context).add(
        LoginButtonPressed(
          userName: _userNameController.text,
          password: _passwordController.text,
        ),
      );
    }

    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          SnackbarHelper.showError(
            context,
            'Login Failed.',
          );
        }
      },
      child: BlocBuilder<LoginBloc, LoginState>(builder: (context, state) {
        return AuthForm(
          inputs: [
            BasicInput(
              textEditingController: _userNameController,
              labelText: 'User Name',
              prefixIcon: const Icon(EvaIcons.person),
              isRequired: true,
            ),
            BasicInput(
              textEditingController: _passwordController,
              labelText: 'Password',
              prefixIcon: const Icon(EvaIcons.lock),
              isPassword: true,
              isRequired: true,
            ),
          ],
          onSubmit: _onLoginButtonPressed,
          buttonText: "Log In",
          onRedirect: () {
            BlocProvider.of<NavigatorBloc>(context)
                .add(NavigateToRegisterEvent());
          },
          redirectText: "Don't have an account?",
          redirectTargetName: "Register",
          subTitle: "Login into the Pensieve Application",
          image: "assets/logo.png",
          isLoading: state is LoginLoading,
        );
      }),
    );
  }
}
