import 'dart:math';

import 'package:flutter/material.dart';

class AppColors {
  // #023E8A
  static const Color mainColor = Color.fromRGBO(2, 62, 138, 1);

  static MaterialColor main = MaterialColor(
    mainColor.value,
    {
      50: tintColor(mainColor, 0.9),
      100: tintColor(mainColor, 0.8),
      200: tintColor(mainColor, 0.6),
      300: tintColor(mainColor, 0.4),
      400: tintColor(mainColor, 0.2),
      500: mainColor,
      600: shadeColor(mainColor, 0.1),
      700: shadeColor(mainColor, 0.2),
      800: shadeColor(mainColor, 0.3),
      900: shadeColor(mainColor, 0.4),
    },
  );

  static int tintValue(int value, double factor) =>
      max(0, min((value + ((255 - value) * factor)).round(), 255));

  static Color tintColor(Color color, double factor) => Color.fromRGBO(
        tintValue(color.red, factor),
        tintValue(color.green, factor),
        tintValue(color.blue, factor),
        1,
      );

  static int shadeValue(int value, double factor) => max(
        0,
        min(
          value - (value * factor).round(),
          255,
        ),
      );

  static Color shadeColor(Color color, double factor) => Color.fromRGBO(
        shadeValue(color.red, factor),
        shadeValue(color.green, factor),
        shadeValue(color.blue, factor),
        1,
      );
}
