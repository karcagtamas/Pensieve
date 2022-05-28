import 'package:flutter/material.dart';

class Badge extends StatelessWidget {
  const Badge({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 80,
      color: Colors.blue.shade200,
      child: const Icon(
        Icons.star,
        size: 40,
      ),
    );
  }
}
