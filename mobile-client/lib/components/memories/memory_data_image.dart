import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/components/memories/memory_image.dart' as mimg;
import 'package:pensieve/dtos/memory_maker/file_header.dto.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';
import 'package:pensieve/screens/common/viewer_screen.dart';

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
    return GestureDetector(
      onTap: () {
        final memoryRepository =
            RepositoryProvider.of<MemoryRepository>(context);
        BlocProvider.of<NavigatorBloc>(context).add(
          NavigateToViewerEvent(
            ViewerInput(
              uri: memoryRepository.getFileContentUrl(file.fileStoreId),
              type: ViewerType.Image,
            ),
          ),
        );
      },
      child: Container(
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
      ),
    );
  }
}
