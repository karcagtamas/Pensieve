import 'package:flutter/material.dart';
import 'package:pensieve/components/memories/memory_image.dart' as mimg;
import 'package:pensieve/dtos/memory_maker/file_header.dto.dart';

class MemoryDataImage extends StatelessWidget {
  final FileHeaderDTO file;
  final double? width;
  final double? height;

  const MemoryDataImage({
    Key? key,
    required this.file,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(
          20,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          20,
        ),
        child: mimg.MemoryImage(
          id: file.fileStoreId,
          height: height,
          width: width,
        ),
      ),
    );
  }
}
