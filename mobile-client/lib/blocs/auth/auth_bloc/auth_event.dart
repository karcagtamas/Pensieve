part of 'auth_bloc.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class AppStarted extends AuthenticationEvent {}

class LoggedIn extends AuthenticationEvent {
  final TokenDTO dto;
  const LoggedIn({required this.dto});

  @override
  List<Object> get props => [dto];

  @override
  String toString() => "LoggedIn {$dto}";
}

class LoggedOut extends AuthenticationEvent {}
