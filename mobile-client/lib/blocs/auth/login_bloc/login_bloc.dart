import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/auth_bloc/auth_bloc.dart';
import 'package:pensieve/models/auth/login.model.dart';
import 'package:pensieve/repositories/auth_repository.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;
  final AuthenticationBloc authenticationBloc;

  LoginBloc({required this.authRepository, required this.authenticationBloc})
      : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());

      try {
        final dto = await authRepository.login(LoginModel(
          userName: event.userName,
          password: event.password,
        ));

        authenticationBloc.add(LoggedIn(dto: dto));
        emit(LoginInitial());
      } catch (error) {
        print(error);
        emit(LoginFailure(error: error.toString()));
      }
    });
  }
}
