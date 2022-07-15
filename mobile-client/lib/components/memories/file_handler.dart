import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/dtos/memories/file_type.dto.dart';
import 'package:pensieve/helpers/confirm.helper.dart';
import 'package:pensieve/helpers/mime.helper.dart';
import 'package:pensieve/helpers/snackbar.helper.dart';
import 'package:pensieve/repositories/memories/file_type_repository.dart';
import 'package:uuid/uuid.dart';

import 'memory_quick_image.dart';

class FileHandler extends StatelessWidget {
  final List<AddedFile> files;
  final void Function(List<AddedFile>) onUpdate;

  const FileHandler({
    Key? key,
    required this.files,
    required this.onUpdate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 3,
      primary: false,
      padding: const EdgeInsets.all(8),
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      children: [
        ...files.map(
          (x) => MemoryQuickImage(
            onTap: () {
              ConfirmHelper.showConfirm(context,
                      "Are you sure want to remove file from the list?")
                  .then(
                (value) {
                  if (value == true) {
                    onUpdate(
                        files.where((element) => element.id != x.id).toList());
                  }
                },
              );
            },
            imagePath: x.file.path,
          ),
        ),
        MemoryQuickImage(
          onTap: () => openAddImage(context),
        ),
      ],
    );
  }

  void openAddImage(BuildContext ctx) async {
    showModalBottomSheet<FileTypeDTO>(
      context: ctx,
      builder: (ctx) {
        final fileTypeRepository =
            RepositoryProvider.of<FileTypeRepository>(ctx);

        return FutureBuilder<List<FileTypeDTO>>(
          future: fileTypeRepository.getAllType(true),
          builder: (ctx, snapshot) {
            final list = snapshot.data ?? List.empty();
            return Padding(
              padding: const EdgeInsets.all(4.0),
              child: Wrap(
                children: [
                  ...list.map(
                    (e) => ListTile(
                      title: Text(
                        e.title,
                        style: TextStyle(
                          color: Theme.of(ctx).primaryColor,
                        ),
                      ),
                      onTap: () => Navigator.of(ctx).pop(e),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      isDismissible: false,
    ).then((value) {
      if (value != null) {
        addImage(ctx, value);
      }
    });
  }

  void addImage(
    BuildContext ctx,
    FileTypeDTO dto,
  ) {
    FilePicker.platform
        .pickFiles(
      type: FileType.custom,
      allowedExtensions: MimeHelper.getExtensions(dto),
      allowMultiple: true,
      withData: true,
    )
        .then((res) {
      if (res != null) {
        final newFiles = res.files
            .where(
                (element) => element.extension != null && element.path != null)
            .map(
              (e) => AddedFile(
                id: const Uuid().v1(),
                file: e,
                fileType: dto,
              ),
            );

        if (newFiles.length != res.files.length) {
          SnackbarHelper.showError(
            ctx,
            'Some file cannot be added.',
          );
          return;
        }

        onUpdate([...files, ...newFiles]);
      }
    }).onError((error, stackTrace) {
      if (error is PlatformException) {
        if (error.code == "read_external_storage_denied") {
          SnackbarHelper.showError(
            ctx,
            'External read denied.',
          );
        } else {
          SnackbarHelper.showError(
            ctx,
            'Error during file reading.',
          );
        }
      }
    });
  }
}

class AddedFile {
  final String id;
  final PlatformFile file;
  final FileTypeDTO fileType;

  const AddedFile({
    required this.id,
    required this.file,
    required this.fileType,
  });
}
