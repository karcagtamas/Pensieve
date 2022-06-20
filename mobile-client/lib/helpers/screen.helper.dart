// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:pensieve/router/routes.dart';

class Screen {
  final RouteKey key;
  final String title;
  final Widget Function() builder;

  const Screen({
    required this.key,
    required this.title,
    required this.builder,
  });
}
