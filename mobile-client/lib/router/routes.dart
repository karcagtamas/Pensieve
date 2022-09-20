// ignore_for_file: constant_identifier_names

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/memories/memory_maker_bloc/memory_maker_bloc.dart';
import 'package:pensieve/repositories/memories/memory_repository.dart';
import 'package:pensieve/repositories/user_repository.dart';
import 'package:pensieve/screens/auth/login_screen.dart';
import 'package:pensieve/screens/auth/register_screen.dart';
import 'package:pensieve/screens/common/viewer_screen.dart';
import 'package:pensieve/screens/main/error/notfound_screen.dart';
import 'package:pensieve/screens/main/landing_screen.dart';
import 'package:pensieve/screens/main/main_screen.dart';
import 'package:pensieve/screens/memories/memory_maker_screen.dart';
import 'package:pensieve/screens/memories/memory_screen.dart';

class Routes {
  Routes();

  List<AppRoute> all() {
    return [
      // Unauthenticated
      AppRoute.unauthenticated(
        key: RouteKey.Login,
        name: LoginScreen.routeName,
        title: 'Login',
        builder: (ctx) => const LoginScreen(),
      ),
      AppRoute.unauthenticated(
        key: RouteKey.Register,
        name: RegisterScreen.routeName,
        title: 'Register',
        builder: (ctx) => const RegisterScreen(),
      ),

      // Authenticated
      AppRoute.authenticated(
        key: RouteKey.Main,
        name: MainScreen.routeName,
        title: 'Main',
        builder: (ctx) {
          return MainScreen(
            userRepository: RepositoryProvider.of<UserRepository>(ctx),
            routeKey: ModalRoute.of(ctx)?.settings.arguments as RouteKey? ??
                RouteKey.Dashboard,
          );
        },
      ),
      AppRoute.authenticated(
        key: RouteKey.Memory,
        name: MemoryScreen.routeName,
        title: "Memory",
        builder: (ctx) => const MemoryScreen(),
      ),
      AppRoute.authenticated(
        key: RouteKey.Viewer,
        name: ViewerScreen.routeName,
        title: "View",
        builder: (ctx) => const ViewerScreen(),
      ),
      AppRoute(
        key: RouteKey.MemoryMaker,
        name: MemoryMakerScreen.routeName,
        title: 'Memory Maker',
        builder: (ctx) => BlocProvider<MemoryMakerBloc>(
          create: (ctx) => MemoryMakerBloc(
            memoryRepository: RepositoryProvider.of<MemoryRepository>(ctx),
          ),
          child: const MemoryMakerScreen(),
        ),
      ),

      // Others
      AppRoute(
        key: RouteKey.Landing,
        name: LandingScreen.routeName,
        title: 'Home',
        builder: (ctx) => const LandingScreen(),
      ),
      AppRoute(
        key: RouteKey.NotFound,
        name: NotFoundScreen.routeName,
        title: '404',
        builder: (ctx) => const NotFoundScreen(),
        notFound: true,
      ),
    ];
  }

  AppRoute notFound() {
    return all().firstWhere((element) => element.notFound);
  }

  List<AppRoute> unauthenticated() {
    return all().where((element) => element.unauthenticated).toList();
  }

  List<AppRoute> authenticated() {
    return all().where((element) => element.authenticated).toList();
  }

  AppRoute? find(String route) {
    return all().firstWhere((element) => element.name == route);
  }

  AppRoute findByKey(RouteKey key) {
    return all().firstWhere((element) => element.key == key);
  }
}

class AppRoute {
  final RouteKey key;
  final String name;
  final String title;
  final Widget Function(BuildContext) builder;
  final bool authenticated;
  final bool unauthenticated;
  final bool notFound;

  AppRoute({
    required this.key,
    required this.name,
    required this.title,
    required this.builder,
    this.notFound = false,
  })  : authenticated = false,
        unauthenticated = false;

  AppRoute.authenticated({
    required this.key,
    required this.name,
    required this.title,
    required this.builder,
  })  : authenticated = true,
        unauthenticated = false,
        notFound = false;

  AppRoute.unauthenticated({
    required this.key,
    required this.name,
    required this.title,
    required this.builder,
  })  : authenticated = false,
        unauthenticated = true,
        notFound = false;

  @override
  String toString() {
    return "{ key: $key, name: $name, title: $title }";
  }
}

class AppRoutePath {
  final AppRoute? route;
  final bool unknown;

  AppRoutePath.page(this.route) : unknown = false;

  AppRoutePath.unknow()
      : route = null,
        unknown = true;

  @override
  String toString() {
    return "{ route: $route, unknow: $unknown }";
  }
}

enum RouteKey {
  Landing,

  NotFound,

  Login,
  Register,

  Main,
  Dashboard,
  Profile,
  Film,
  Memories,
  MemoryMaker,
  Trophies,
  Memory,
  Timeline,
  AddTimeline,

  Viewer,
}
