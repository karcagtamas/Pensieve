import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/memories/memory_maker_bloc/memory_maker_bloc.dart';
import 'package:pensieve/helpers/screen.helper.dart';
import 'package:pensieve/helpers/tab.helper.dart';
import 'package:pensieve/layouts/main_layout.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';
import 'package:pensieve/repositories/user_repository.dart';
import 'package:pensieve/screens/main/dashboard_screen.dart';
import 'package:pensieve/screens/memories/memories_screen.dart';
import 'package:pensieve/screens/memories/memory_maker_screen.dart';
import 'package:pensieve/screens/profile/profile_screen.dart';
import 'package:pensieve/screens/profile/profile_settings.dart';
import 'package:pensieve/screens/trophies/trophies_screen.dart';

class MainScreen extends StatefulWidget {
  static const String routeName = "/main";

  final UserRepository userRepository;

  const MainScreen({
    Key? key,
    required this.userRepository,
  }) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  TabKey currentTab = TabKey.Other;
  final Screen dashboard = Screen(
    title: 'Dashboard',
    key: ScreenKey.Dashboard,
    builder: () => const DashboardScreen(),
  );
  final Screen memoryMaker = Screen(
    title: 'Memory Maker',
    key: ScreenKey.MemoryMaker,
    builder: () => BlocProvider<MemoryMakerBloc>(
      create: (ctx) => MemoryMakerBloc(
        memoryRepository: RepositoryProvider.of<MemoryRepository>(ctx),
      ),
      child: const MemoryMakerScreen(),
    ),
  );
  final List<TabScreen> tabScreens = [
    TabScreen(
      title: 'Profile',
      key: TabKey.Profile,
      icon: Icons.person,
      builder: () => const ProfileScreen(),
      side: TabSide.Left,
    ),
    TabScreen(
      title: 'Memories',
      key: TabKey.Memories,
      icon: Icons.dashboard,
      builder: () => const MemoriesScreen(),
      side: TabSide.Left,
    ),
    TabScreen(
      title: 'Settings',
      key: TabKey.ProfileSettings,
      icon: Icons.settings,
      builder: () => const ProfileSettingsScreen(),
      side: TabSide.Right,
    ),
    TabScreen(
      title: 'Trophies',
      key: TabKey.Trophies,
      icon: Icons.flag,
      builder: () => const TrophiesScreen(),
      side: TabSide.Right,
    ),
  ];

  final PageStorageBucket bucket = PageStorageBucket();
  Widget currentScreen = const DashboardScreen();

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      userRepository: widget.userRepository,
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
        onPressed: () {
          setState(() {
            currentScreen = memoryMaker.builder();
            currentTab = TabKey.Other;
          });
        },
      ),
      onIconTap: () {
        setState(() {
          currentScreen = dashboard.builder();
          currentTab = TabKey.Other;
        });
      },
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildNavigatorButtons(
                  tabScreens.where((e) => e.side == TabSide.Left).toList(),
                  context,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: _buildNavigatorButtons(
                  tabScreens.where((e) => e.side == TabSide.Right).toList(),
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
}
