import 'package:flutter/material.dart';
import 'package:pensieve/layouts/main_layout.dart';
import 'package:pensieve/layouts/side_navigator.dart';
import 'package:pensieve/repositories/user_repository.dart';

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
  @override
  Widget build(BuildContext context) {
    return MainLayout(
      userRepository: widget.userRepository,
      child: Row(
        children: const [
          SideNavigator(),
          Center(
            child: Text("Hi!"),
          ),
        ],
      ),
    );
  }
}
