import 'package:flutter/material.dart';

class MemoryQuickImage extends StatelessWidget {
  final void Function() onTap;

  const MemoryQuickImage({
    Key? key,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        height: 180,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(
            20,
          ),
        ),
        child: const Center(
          child: Text('Tap to add a memory'),
        ),
      ),
    );
  }
}
