import 'package:flutter/material.dart';

class IconSwitch extends StatelessWidget {
  final bool value;
  final Icon active;
  final Icon inactive;
  final void Function(bool) onChanged;

  const IconSwitch({
    Key? key,
    required this.value,
    required this.active,
    required this.inactive,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return value
        ? IconButton(
            icon: active,
            onPressed: () => onChanged(false),
          )
        : IconButton(
            icon: inactive,
            onPressed: () => onChanged(true),
          );
  }
}
