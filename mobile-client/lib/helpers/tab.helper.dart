// ignore_for_file: constant_identifier_names

import 'package:flutter/cupertino.dart';
import 'package:pensieve/helpers/screen.helper.dart';

enum TabSide {
  Left,
  Right,
}

class TabScreen extends Screen {
  final IconData icon;
  final TabSide side;

  const TabScreen({
    required super.title,
    required super.key,
    required super.builder,
    required this.icon,
    required this.side,
  });

  @override
  String toString() {
    return "[$title, $key, $side]";
  }
}
