import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth_bloc/auth.dart';
import 'package:pensieve/repositories/auth_repository.dart';
import 'package:pensieve/repositories/domain_repository.dart';
import 'package:pensieve/repositories/resource_repository.dart';
import 'package:pensieve/repositories/user_repository.dart';
import 'package:pensieve/router/routes.dart';
import 'package:pensieve/screens/landing_screen.dart/landing_screen.dart';
import 'package:pensieve/styles/theme.dart';

import 'blocs/navigator_bloc/navigator_bloc.dart';
import 'configurations/app_config.dart';

void main() {
  final AppConfig config = AppConfig();

  final GlobalKey<NavigatorState> navigatorState = GlobalKey<NavigatorState>();
  final Routes routes = Routes();
  final NavigatorBloc navigatorBloc = NavigatorBloc(
    navigator: navigatorState,
    routes: routes,
  );

  final AuthRepository authRepository = AuthRepository(config);
  final AuthenticationBloc authenticationBloc = AuthenticationBloc(
    authRepository: authRepository,
    navigatorBloc: navigatorBloc,
  );

  runApp(MyApp(
    config: config,
    routes: routes,
    navigatorStateKey: navigatorState,
    authRepository: authRepository,
    authenticationBloc: authenticationBloc,
    navigatorBloc: navigatorBloc,
  ));
}

class MyApp extends StatelessWidget {
  final AppConfig config;
  final Routes routes;
  final GlobalKey<NavigatorState> navigatorStateKey;

  final AuthRepository authRepository;
  final AuthenticationBloc authenticationBloc;
  final NavigatorBloc navigatorBloc;

  const MyApp({
    Key? key,
    required this.config,
    required this.routes,
    required this.navigatorStateKey,
    required this.authRepository,
    required this.navigatorBloc,
    required this.authenticationBloc,
  }) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pensieve',
      theme: ThemeData(
        primarySwatch: AppColors.main,
      ),
      navigatorKey: navigatorStateKey,
      builder: (ctx, widget) => MultiRepositoryProvider(
        providers: [
          RepositoryProvider(create: (ctx) => authRepository),
          RepositoryProvider(create: (ctx) => UserRepository(config)),
          RepositoryProvider(create: (ctx) => DomainRepository(config)),
          RepositoryProvider(create: (ctx) => ResourceRepository(config)),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<NavigatorBloc>(
              create: (context) => navigatorBloc,
            ),
            BlocProvider<AuthenticationBloc>(
              create: (context) => authenticationBloc..add(AppStarted()),
            ),
          ],
          child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
            builder: (context, state) {
              return Container(
                child: widget,
              );
            },
          ),
        ),
      ),
      initialRoute: LandingScreen.routeName,
      routes: {for (var item in routes.all()) item.name: item.builder},
    );
  }
}
