import 'package:flutter/material.dart';

class IntroductionPlaceholder extends StatelessWidget {
  const IntroductionPlaceholder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blue.shade50,
        border: Border.all(
          width: 4,
          color: Theme.of(context).primaryColor,
        ),
      ),
      height: 120,
      width: 120,
      child: Icon(
        Icons.play_arrow,
        size: 60,
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}
