import 'package:badges/badges.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/auth_bloc/auth_bloc.dart';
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
      appBar: AppBar(
        leading: GestureDetector(
          onTap: onIconTap,
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Badge(
              badgeContent: const Text(
                '1',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              badgeColor: Colors.orange,
              child: Image.asset("assets/logo.png"),
            ),
          ),
        ),
        title: Row(
          children: [
            Text(
              'Penseieve',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              BlocProvider.of<AuthenticationBloc>(context).add(LoggedOut());
            },
            icon: const Icon(EvaIcons.logOutOutline),
            color: Theme.of(context).primaryColor,
          )
        ],
      ),
      body: child,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
