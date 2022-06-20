part of 'navigator_bloc.dart';

abstract class NavState extends Equatable {
  const NavState();

  @override
  List<Object?> get props => [];
}

class InitialState extends NavState {}

class NavigatedState extends NavState {
  final RouteKey routeKey;
  final dynamic args;
  final List<RouteKey> prevs;

  const NavigatedState(
    this.routeKey,
    this.args, {
    this.prevs = const [],
  });

  @override
  List<Object?> get props => [routeKey, args];
}
