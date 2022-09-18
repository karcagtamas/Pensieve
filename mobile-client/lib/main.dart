import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/auth_bloc/auth_bloc.dart';
import 'package:pensieve/repositories/abstract_repository.dart';
import 'package:pensieve/repositories/auth/auth_repository.dart';
import 'package:pensieve/repositories/film/film_repository.dart';
import 'package:pensieve/repositories/memories/file_type_repository.dart';
import 'package:pensieve/repositories/memories/memory_category_repository.dart';
import 'package:pensieve/repositories/memories/memory_repository.dart';
import 'package:pensieve/repositories/memories/timeline_repository.dart';
import 'package:pensieve/repositories/user_repository.dart';
import 'package:pensieve/router/routes.dart';
import 'package:pensieve/screens/main/landing_screen.dart';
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

  final repositorySettings = RepositorySettings(
      config, () => navigatorBloc.add(NavigateToLoginEvent()));
  final AuthRepository authRepository = AuthRepository(repositorySettings);
  final AuthenticationBloc authenticationBloc = AuthenticationBloc(
    authRepository: authRepository,
    navigatorBloc: navigatorBloc,
  );

  runApp(MyApp(
    repositorySettings: repositorySettings,
    routes: routes,
    navigatorStateKey: navigatorState,
    authRepository: authRepository,
    authenticationBloc: authenticationBloc,
    navigatorBloc: navigatorBloc,
  ));
}

class MyApp extends StatelessWidget {
  final RepositorySettings repositorySettings;
  final Routes routes;
  final GlobalKey<NavigatorState> navigatorStateKey;

  final AuthRepository authRepository;
  final AuthenticationBloc authenticationBloc;
  final NavigatorBloc navigatorBloc;

  const MyApp({
    Key? key,
    required this.repositorySettings,
    required this.routes,
    required this.navigatorStateKey,
    required this.authRepository,
    required this.navigatorBloc,
    required this.authenticationBloc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pensieve',
      theme: ThemeData(
        primarySwatch: AppColors.main,
        useMaterial3: true,
        sliderTheme: const SliderThemeData(
          trackHeight: 2,
          trackShape: RoundedRectSliderTrackShape(),
          thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8),
          overlayShape: RoundSliderOverlayShape(overlayRadius: 18),
          tickMarkShape: RoundSliderTickMarkShape(),
          valueIndicatorShape: PaddleSliderValueIndicatorShape(),
        ),
      ),
      navigatorKey: navigatorStateKey,
      builder: (ctx, widget) => MultiRepositoryProvider(
        providers: [
          RepositoryProvider(create: (ctx) => authRepository),
          RepositoryProvider(
              create: (ctx) => UserRepository(repositorySettings)),
          RepositoryProvider(
              create: (ctx) => MemoryRepository(repositorySettings)),
          RepositoryProvider(
              create: (ctx) => MemoryCategoryRepository(repositorySettings)),
          RepositoryProvider(
              create: (ctx) => FileTypeRepository(repositorySettings)),
          RepositoryProvider(
              create: (ctx) => FilmRepository(repositorySettings)),
          RepositoryProvider(
              create: (ctx) => TimelineRepository(repositorySettings)),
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
          child: Container(
            child: widget,
          ),
        ),
      ),
      initialRoute: LandingScreen.routeName,
      routes: {for (var item in routes.all()) item.name: item.builder},
    );
  }
}
