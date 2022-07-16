import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/register_bloc/register_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/components/auth/auth_form.dart';
import 'package:pensieve/components/common/inputs/basic_date_picker.dart';
import 'package:pensieve/components/common/inputs/basic_input.dart';
import 'package:pensieve/helpers/snackbar.helper.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({Key? key}) : super(key: key);

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordConfirmController = TextEditingController();
  final _emailController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _birthDayController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _onRegisterButtonPressed() {
      BlocProvider.of<RegisterBloc>(context).add(
        RegisterButtonPressed(
          userName: _userNameController.text,
          password: _passwordController.text,
          email: _emailController.text,
          fullName: _fullNameController.text,
          birthday: DateTime.parse(_birthDayController.text),
        ),
      );
    }

    return BlocListener<RegisterBloc, dynamic>(
      listener: (context, state) {
        if (state is RegisterFailure) {
          SnackbarHelper.showError(
            context,
            'Registration Failed.',
          );
        } else if (state is RegisterSuccess) {
          SnackbarHelper.showSuccess(
            context,
            'Registration was successful.',
          );

          BlocProvider.of<RegisterBloc>(context).add(RegisterReseted());
        } else if (state is RegisterInitial) {
          _clearForm();
        }
      },
      child: BlocBuilder<RegisterBloc, dynamic>(builder: (context, state) {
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
            BasicInput(
              textEditingController: _passwordConfirmController,
              labelText: 'Password Confirm',
              prefixIcon: const Icon(EvaIcons.lock),
              isPassword: true,
              isRequired: true,
              validator: (val) {
                if (_passwordController.text != val) {
                  return "Passwords don't match";
                }

                return null;
              },
            ),
            BasicInput(
              textEditingController: _emailController,
              labelText: 'E-mail',
              prefixIcon: const Icon(EvaIcons.email),
              isRequired: true,
              isEmail: true,
            ),
            BasicInput(
              textEditingController: _fullNameController,
              labelText: 'Full Name',
              isRequired: true,
            ),
            BasicDatePicker(
              dateController: _birthDayController,
              labelText: 'Birthday',
              isRequired: true,
            ),
          ],
          onSubmit: _onRegisterButtonPressed,
          buttonText: "Sign Up",
          onRedirect: () {
            BlocProvider.of<NavigatorBloc>(context).add(NavigateToLoginEvent());
          },
          redirectText: "Already have an account?",
          redirectTargetName: "Login",
          subTitle: "Register into the Pensieve Application",
          isLoading: state is RegisterLoading,
        );
      }),
    );
  }

  void _clearForm() {
    _userNameController.text = '';
    _passwordController.text = '';
    _passwordConfirmController.text = '';
    _emailController.text = '';
    _fullNameController.text = '';
    _birthDayController.text = '';
  }
}
