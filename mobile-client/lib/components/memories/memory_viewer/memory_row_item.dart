import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/dtos/memory_maker/memory_list.dto.dart';
import 'package:pensieve/helpers/storage.helper.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

class MemoryRowItem extends StatelessWidget {
  final MemoryListDTO memory;
  final void Function() onTap;

  const MemoryRowItem({
    Key? key,
    required this.memory,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final memoryRepository = RepositoryProvider.of<MemoryRepository>(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 100,
        width: 140,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: FutureBuilder<String?>(
          future: StorageHelper.getAccessToken(),
          builder: (context, snapshot) {
            if (snapshot.data == null) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).primaryColor,
                ),
              );
            }

            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                memoryRepository.getFileContentUrl(memory.file.id),
                height: 100,
                fit: BoxFit.cover,
                headers: memoryRepository.getHeaders(
                  snapshot.data,
                ),
                loadingBuilder: (ctx, child, loading) {
                  if (loading == null) {
                    return child;
                  }

                  return Center(
                    child: CircularProgressIndicator(
                      color: Theme.of(ctx).primaryColor,
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
