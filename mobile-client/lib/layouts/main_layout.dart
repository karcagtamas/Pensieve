import 'package:flutter/material.dart';
import 'package:pensieve/layouts/layout.helper.dart';
import 'package:pensieve/repositories/user_repository.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final UserRepository userRepository;
  final void Function()? onIconTap;

  const MainLayout({
    Key? key,
    required this.child,
    required this.userRepository,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.onIconTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LayoutHelper.buildAppBar(
        context,
        onIconTap: onIconTap,
      ),
      body: child,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
