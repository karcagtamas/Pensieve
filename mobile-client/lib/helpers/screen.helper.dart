// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

enum ScreenKey {
  Dashboard,
  MemoryMaker,
}

class Screen {
  final ScreenKey key;
  final String title;
  final Widget Function() builder;

  const Screen({
    required this.key,
    required this.title,
    required this.builder,
  });
}
