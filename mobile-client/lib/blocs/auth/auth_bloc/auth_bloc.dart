import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/repositories/auth/auth_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:pensieve/dtos/auth/token.dto.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthRepository authRepository;
  final NavigatorBloc navigatorBloc;

  AuthenticationBloc({
    required this.authRepository,
    required this.navigatorBloc,
  }) : super(AuthenticationUninitialized()) {
    on<AppStarted>((event, emit) async {
      final bool hasToken = await authRepository.hasToken();

      if (hasToken) {
        emit(AuthenticationAuthenticated());
        await _authenticate(emit);
        navigatorBloc.add(NavigateToMainEvent());
      } else {
        emit(AuthenticationUnauthenticated());
        await _unauthenticate(emit);
      }
    });

    on<LoggedIn>((event, emit) async {
      emit(AuthenticationLoading());
      await authRepository.persistToken(event.dto);
      navigatorBloc.add(NavigateToMainEvent());
      await _authenticate(emit);
    });

    on<LoggedOut>((event, emit) async {
      emit(AuthenticationLoading());
      await authRepository.logout();
      await authRepository.deleteToken();
      navigatorBloc.add(NavigateToLandingEvent());
      await _unauthenticate(emit);
    });
  }

  Future<void> _authenticate(Emitter<AuthenticationState> emit) async {
    emit(AuthenticationAuthenticated());
  }

  Future<void> _unauthenticate(Emitter<AuthenticationState> emit) async {
    emit(AuthenticationUnauthenticated());
  }
}
