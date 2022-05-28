import 'package:flutter/material.dart';

class AffectedPeopleCounter extends StatelessWidget {
  final int value;

  const AffectedPeopleCounter({
    Key? key,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          width: 140,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(60),
            border: Border.all(
              width: 2,
              color: Colors.black,
            ),
          ),
          padding: const EdgeInsets.only(
            top: 8,
            bottom: 12,
          ),
          margin: const EdgeInsets.only(
            bottom: 8,
          ),
          child: Text(
            'AP: $value',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
          ),
          decoration: BoxDecoration(
            color: Colors.blue.shade200,
            borderRadius: BorderRadius.circular(60),
            border: Border.all(
              width: 2,
              color: Colors.black,
            ),
          ),
          child: const Text(
            'Affected People',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
