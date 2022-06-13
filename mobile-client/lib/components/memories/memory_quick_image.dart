import 'dart:io';

import 'package:flutter/material.dart';

class MemoryQuickImage extends StatelessWidget {
  final void Function() onTap;
  final String? imagePath;

  const MemoryQuickImage({
    Key? key,
    required this.onTap,
    this.imagePath,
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
        child: imagePath == null
            ? const Center(
                child: Text('Tap to add a memory'),
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(
                  20,
                ),
                child: Image.file(
                  File(imagePath as String),
                  fit: BoxFit.cover,
                ),
              ),
      ),
    );
  }
}
