import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/router/routes.dart';
import 'package:pensieve/screens/common/viewer_screen.dart';

part 'navigator_event.dart';
part 'navigator_state.dart';

class NavigatorBloc extends Bloc<NavigatorEvent, NavState> {
  final GlobalKey<NavigatorState> navigator;
  final Routes routes;

  NavigatorBloc({
    required this.routes,
    required this.navigator,
  }) : super(InitialState()) {
    on<NavigateToMainEvent>(
      (event, emit) => _simpleNavigate(
        RouteKey.Main,
        emit,
        args: event.route,
      ),
    );
    on<NavigateToLoginEvent>(
        (event, emit) => _simpleNavigate(RouteKey.Login, emit));
    on<NavigateToRegisterEvent>(
        (event, emit) => _simpleNavigate(RouteKey.Register, emit));
    on<NavigateToNotFoundEvent>(
        (event, emit) => _simpleNavigate(RouteKey.NotFound, emit));
    on<NavigateToLandingEvent>(
        (event, emit) => _simpleNavigate(RouteKey.Landing, emit));
    on<NavigateToMemoryEvent>(
      (event, emit) => _simpleNavigate(
        RouteKey.Memory,
        emit,
        replace: false,
        args: event.memory,
      ),
    );
    on<NavigateToViewerEvent>(
      (event, emit) => _simpleNavigate(
        RouteKey.Viewer,
        emit,
        replace: false,
        args: event.input,
      ),
    );
    on<NavigateToMemoryMakerEvent>(
      (event, emit) => _simpleNavigate(
        RouteKey.MemoryMaker,
        emit,
        replace: false,
        args: event.timelineId,
        afterAction: event.afterAction,
      ),
    );

    on<NavigatorPop>(
      (event, emit) {
        // Splice prevs array
        List<RouteKey> prevs = [];
        RouteKey? last;

        if (state is NavigatedState) {
          final navState = state as NavigatedState;
          prevs = [...navState.prevs.take(navState.prevs.length - 1)];
          last = navState.prevs.last;
        }

        navigator.currentState?.pop();

        // Refresh Navigated state
        if (last != null) {
          emit(
            NavigatedState(
              last,
              null,
              prevs: prevs,
            ),
          );
        }
      },
    );
  }

  void _simpleNavigate(
    RouteKey routeKey,
    Emitter<NavState> emit, {
    bool replace = true,
    dynamic args,
    Function()? afterAction,
  }) {
    try {
      final route = routes.findByKey(routeKey);
      if (replace) {
        navigator.currentState
            ?.pushReplacementNamed(
          route.name,
          arguments: args,
        )
            .then((value) {
          if (afterAction != null) {
            afterAction();
          }
        });
      } else {
        navigator.currentState
            ?.pushNamed(
          route.name,
          arguments: args,
        )
            .then((value) {
          if (afterAction != null) {
            afterAction();
          }
        });
      }

      List<RouteKey> prevs = [];

      if (!replace) {
        if (state is NavigatedState) {
          final navState = state as NavigatedState;
          prevs = [...navState.prevs, navState.routeKey];
        }
      }

      print('Navigated to ${route.name}');
      emit(NavigatedState(
        routeKey,
        args,
        prevs: prevs,
      ));
    } catch (error) {
      final route = routes.findByKey(RouteKey.NotFound);
      navigator.currentState?.pushReplacementNamed(route.name);
      print('Navigated to ${route.name}');
      emit(NavigatedState(RouteKey.NotFound, args));
    }
  }
}
