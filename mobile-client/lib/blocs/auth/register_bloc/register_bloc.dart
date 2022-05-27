import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pensieve/models/auth/register.model.dart';
import 'package:pensieve/repositories/auth_repository.dart';

part 'register_event.dart';
part 'register_state.dart';

class ReigsterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthRepository authRepository;

  ReigsterBloc({required this.authRepository}) : super(RegisterInitial()) {
    on<RegisterButtonPressed>((event, emit) async {
      emit(RegisterLoading());

      try {
        await authRepository.register(
          RegisterModel(
            userName: event.userName,
            password: event.password,
            email: event.email,
            fullName: event.fullName,
          ),
        );

        emit(RegisterInitial());
      } catch (error) {
        emit(RegisterFailure(error: error.toString()));
      }
    });
  }
}
