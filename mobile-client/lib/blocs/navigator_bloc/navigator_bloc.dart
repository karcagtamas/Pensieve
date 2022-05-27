import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/router/routes.dart';

class NavigatorBloc extends Bloc<NavigatorEvent, dynamic> {
  final GlobalKey<NavigatorState> navigator;
  final Routes routes;

  NavigatorBloc({
    required this.routes,
    required this.navigator,
  }) : super(InitialEvent()) {
    on<NavigateToMainEvent>((event, emit) => _simpleNavigate(RouteKey.Main));
    on<NavigateToLoginEvent>((event, emit) => _simpleNavigate(RouteKey.Login));
    on<NavigateToRegisterEvent>(
        (event, emit) => _simpleNavigate(RouteKey.Register));
    on<NavigateToNotFoundEvent>(
        (event, emit) => _simpleNavigate(RouteKey.NotFound));
    on<NavigateToLandingEvent>(
        (event, emit) => _simpleNavigate(RouteKey.Landing));
  }

  void _simpleNavigate(RouteKey routeKey) {
    try {
      final route = routes.findByKey(routeKey);
      navigator.currentState?.pushReplacementNamed(route.name);
    } catch (error) {
      final route = routes.findByKey(RouteKey.NotFound);
      navigator.currentState?.pushReplacementNamed(route.name);
    }
  }
}

abstract class NavigatorEvent extends Equatable {
  const NavigatorEvent();
}

class InitialEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "InitialEvent";
  }
}

class NavigateToMainEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToMainEvent";
  }
}

class NavigateToLoginEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToLoginEvent";
  }
}

class NavigateToRegisterEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToRegisterEvent";
  }
}

class NavigateToNotFoundEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToNotFoundEvent";
  }
}

class NavigateToLandingEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToLandingEvent";
  }
}
