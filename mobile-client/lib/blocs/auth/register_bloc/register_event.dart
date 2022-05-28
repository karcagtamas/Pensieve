part of 'register_bloc.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

class RegisterButtonPressed extends RegisterEvent {
  final String userName;
  final String password;
  final String email;
  final String fullName;

  const RegisterButtonPressed({
    required this.userName,
    required this.password,
    required this.email,
    required this.fullName,
  });

  @override
  List<Object?> get props => [userName, password, email, fullName];

  @override
  String toString() {
    return 'RegisterButtonPressed {userName: $userName, password: $password, email: $email, fullName: $fullName}';
  }
}

class RegisterReseted extends RegisterEvent {}
