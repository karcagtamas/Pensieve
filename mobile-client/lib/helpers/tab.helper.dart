// ignore_for_file: constant_identifier_names

import 'package:flutter/cupertino.dart';

enum TabKey {
  Memories,
  Profile,
  ProfileSettings,
  Trophies,
  Other,
}

enum TabSide {
  Left,
  Right,
}

class TabScreen {
  final String title;
  final TabKey key;
  final IconData icon;
  final Widget Function() builder;
  final TabSide side;

  const TabScreen({
    required this.title,
    required this.key,
    required this.icon,
    required this.builder,
    required this.side,
  });

  @override
  String toString() {
    return "[$title, $key, $side]";
  }
}
