import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/components/common/authenticated_image.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

class MemoryImage extends StatelessWidget {
  final String id;
  final double? height;
  final double? width;

  const MemoryImage({
    Key? key,
    required this.id,
    this.height,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final memoryRepository = RepositoryProvider.of<MemoryRepository>(context);

    return AuthenticatedImage(
      url: memoryRepository.getFileContentUrl(id),
    );
  }
}
