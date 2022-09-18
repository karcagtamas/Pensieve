import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/memories/memory_maker_bloc/memory_maker_bloc.dart';
import 'package:pensieve/helpers/screen.helper.dart';
import 'package:pensieve/helpers/tab.helper.dart';
import 'package:pensieve/layouts/main_layout.dart';
import 'package:pensieve/repositories/memories/memory_repository.dart';
import 'package:pensieve/repositories/user_repository.dart';
import 'package:pensieve/router/routes.dart';
import 'package:pensieve/screens/film/film_screen.dart';
import 'package:pensieve/screens/main/dashboard_screen.dart';
import 'package:pensieve/screens/memories/memories_screen.dart';
import 'package:pensieve/screens/memories/memory_maker_screen.dart';
import 'package:pensieve/screens/memories/timeline_screen.dart';
import 'package:pensieve/screens/profile/profile_screen.dart';
import 'package:pensieve/screens/trophies/trophies_screen.dart';

class MainScreen extends StatefulWidget {
  static const String routeName = "/main";

  final RouteKey routeKey;

  final UserRepository userRepository;

  const MainScreen({
    Key? key,
    required this.userRepository,
    required this.routeKey,
  }) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  RouteKey currentTab = RouteKey.Dashboard;
  bool initialValueSet = false;

  final PageStorageBucket bucket = PageStorageBucket();
  Widget currentScreen = const DashboardScreen();

  @override
  Widget build(BuildContext context) {
    if (!initialValueSet) {
      setState(() {
        currentTab = widget.routeKey;
        currentScreen = screens
            .firstWhere((element) => element.key == currentTab)
            .builder();
        initialValueSet = true;
      });
    }

    return MainLayout(
      userRepository: widget.userRepository,
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        child: const Icon(Icons.timeline),
        onPressed: () {
          setState(() {
            currentScreen = screens
                .firstWhere((element) => element.key == RouteKey.Timeline)
                .builder();
            currentTab = RouteKey.Timeline;
          });
        },
      ),
      onIconTap: () {
        setState(() {
          currentScreen = screens
              .firstWhere((element) => element.key == RouteKey.Dashboard)
              .builder();
          currentTab = RouteKey.Dashboard;
        });
      },
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 4,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildNavigatorButtons(
                  screens
                      .whereType<TabScreen>()
                      .where((e) => e.side == TabSide.Left)
                      .toList(),
                  context,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: _buildNavigatorButtons(
                  screens
                      .whereType<TabScreen>()
                      .where((e) => e.side == TabSide.Right)
                      .toList(),
                  context,
                ),
              ),
            ],
          ),
        ),
      ),
      child: PageStorage(
        bucket: bucket,
        child: currentScreen,
      ),
    );
  }

  List<Widget> _buildNavigatorButtons(
    List<TabScreen> screens,
    BuildContext ctx,
  ) {
    final color = Theme.of(ctx).primaryColor;
    return [
      ...screens.map(
        (s) => MaterialButton(
          minWidth: 40,
          shape: const CircleBorder(),
          onPressed: () {
            setState(() {
              currentScreen = s.builder();
              currentTab = s.key;
            });
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                s.icon,
                color: currentTab == s.key ? color : Colors.grey,
              ),
              Text(
                s.title,
                style: TextStyle(
                  color: currentTab == s.key ? color : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    ];
  }

  static List<Screen> screens = [
    Screen(
      title: 'Dashboard',
      key: RouteKey.Dashboard,
      builder: () => const DashboardScreen(),
    ),
    Screen(
      title: 'Timeline',
      key: RouteKey.Timeline,
      builder: () => const TimelineScreen(),
    ),
    Screen(
      title: 'Memory Maker',
      key: RouteKey.MemoryMaker,
      builder: () => BlocProvider<MemoryMakerBloc>(
        create: (ctx) => MemoryMakerBloc(
          memoryRepository: RepositoryProvider.of<MemoryRepository>(ctx),
        ),
        child: const MemoryMakerScreen(),
      ),
    ),
    TabScreen(
      title: 'Memories',
      key: RouteKey.Memories,
      icon: Icons.dashboard,
      builder: () => const MemoriesScreen(),
      side: TabSide.Left,
    ),
    TabScreen(
      title: 'Film',
      key: RouteKey.Film,
      icon: Icons.movie,
      builder: () => const FilmScreen(),
      side: TabSide.Left,
    ),
    TabScreen(
      title: 'Profile',
      key: RouteKey.Profile,
      icon: Icons.person,
      builder: () => const ProfileScreen(),
      side: TabSide.Right,
    ),
    TabScreen(
      title: 'Trophies',
      key: RouteKey.Trophies,
      icon: Icons.flag,
      builder: () => const TrophiesScreen(),
      side: TabSide.Right,
    ),
  ];
}
