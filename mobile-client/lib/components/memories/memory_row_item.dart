import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/dtos/memory_maker/file.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_list.dto.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

class MemoryRowItem extends StatelessWidget {
  final MemoryListDTO memory;

  const MemoryRowItem({
    Key? key,
    required this.memory,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final memoryRepository = RepositoryProvider.of<MemoryRepository>(context);

    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 100,
        width: 140,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: FutureBuilder<FileDTO>(
          future: memoryRepository.getFileById(memory.file.id),
          builder: (ctx, snapshot) {
            if (snapshot.data == null) {
              return const Center(
                child: Text('File not loadable'),
              );
            }

            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(
                snapshot.data!.content,
                height: 100,
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ),
    );
  }
}
