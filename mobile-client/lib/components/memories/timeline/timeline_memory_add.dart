import 'package:flutter/material.dart';

class TimelineMemoryAdd extends StatelessWidget {
  final Function() onClick;

  const TimelineMemoryAdd({
    super.key,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 80,
        child: Center(
          child: IconButton(
            iconSize: 32,
            icon: const Icon(Icons.add),
            onPressed: onClick,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ),
    );
  }
}
