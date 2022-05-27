part of 'navigator_bloc.dart';

abstract class NavState extends Equatable {
  const NavState();

  @override
  List<Object?> get props => [];
}

class InitialState extends NavState {}

class NavigatedState extends NavState {
  final RouteKey routeKey;

  const NavigatedState(this.routeKey);

  @override
  List<Object?> get props => [routeKey];
}
