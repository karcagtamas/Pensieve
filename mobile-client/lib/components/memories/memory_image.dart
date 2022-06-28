import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/helpers/storage.helper.dart';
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

    return FutureBuilder<String?>(
      future: StorageHelper.getAccessToken(),
      builder: (context, snapshot) {
        if (snapshot.data == null) {
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
          );
        }

        return Image.network(
          memoryRepository.getFileContentUrl(id),
          fit: BoxFit.cover,
          height: height,
          width: width,
          headers: memoryRepository.getHeaders(
            snapshot.data,
          ),
          loadingBuilder: (ctx, child, loading) {
            if (loading == null) {
              return child;
            }

            return SizedBox(
              width: width,
              height: height,
              child: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(ctx).primaryColor,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
