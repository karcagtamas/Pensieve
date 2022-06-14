import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/components/common/basic_checkbox.dart';
import 'package:pensieve/components/common/basic_input.dart';
import 'package:pensieve/components/common/basic_select.dart';
import 'package:pensieve/components/memories/memory_quick_image.dart';
import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';
import 'package:pensieve/helpers/snackbar.helper.dart';
import 'package:pensieve/models/memory_maker/file.model.dart';
import 'package:pensieve/models/memory_maker/memory.model.dart';
import 'package:pensieve/repositories/memory_maker/memory_category_repository.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

class MemoryMakerScreen extends StatefulWidget {
  const MemoryMakerScreen({Key? key}) : super(key: key);

  @override
  State<MemoryMakerScreen> createState() => _MemoryMakerScreenState();
}

class _MemoryMakerScreenState extends State<MemoryMakerScreen> {
  PlatformFile? _file;
  int? _category;
  bool _saveToFilm = false;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  _addImage(BuildContext ctx) {
    FilePicker.platform
        .pickFiles(
      type: FileType.image,
    )
        .then((res) {
      if (res != null) {
        final f = res.files.first;

        if (f.extension == null || f.path == null) {
          SnackbarHelper.showError(
            ctx,
            'Invalid file.',
          );
          return;
        }

        setState(() {
          _file = f;
        });
      }
    }).onError((error, stackTrace) {
      if (error is PlatformException) {
        if (error.code == "read_external_storage_denied") {
          SnackbarHelper.showError(
            ctx,
            'External read denied.',
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoryRepository =
        RepositoryProvider.of<MemoryCategoryRepository>(context);
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.only(bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MemoryQuickImage(
              onTap: () => _addImage(context),
              imagePath: _file?.path,
            ),
            const SizedBox(
              height: 20,
            ),
            BasicInput(
              textEditingController: _titleController,
              labelText: 'Title',
              isRequired: true,
            ),
            const SizedBox(
              height: 20,
            ),
            BasicInput(
              textEditingController: _descriptionController,
              labelText: 'Description',
              lines: 3,
            ),
            const SizedBox(
              height: 20,
            ),
            _getEditor(context, Icons.mic, "Add your voice to it"),
            const SizedBox(
              height: 20,
            ),
            FutureBuilder<List<MemoryCategoryDTO>>(
              future: categoryRepository.getAllCategory(),
              builder: (context, snapshot) {
                return BasicSelect<MemoryCategoryDTO, int>(
                  labelText: "Category",
                  values: snapshot.data ?? List.empty(),
                  idGetter: (e) => e.id,
                  labelGetter: (e) => e.name,
                  onChanged: (o) {
                    setState(() {
                      _category = o;
                    });
                  },
                  isRequired: true,
                );
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BasicCheckbox(
              label: 'Save to my Film',
              onChanged: (v) {
                if (v != null) {
                  setState(() {
                    _saveToFilm = v;
                  });
                }
              },
            ),
            const SizedBox(
              height: 20,
            ),
            ElevatedButton(
              onPressed: () async {
                // TODO: Add bloc
                // TODO: Refresh token invalidate destroy
                // TODO: Memory load in
                // TODO: mimetype overview
                // TODO: HTTP Error handling
                if (_file == null) {
                  SnackbarHelper.showError(
                    context,
                    'You need to add at least one file.',
                  );
                  return;
                }

                if (_titleController.text.isEmpty) {
                  SnackbarHelper.showError(
                    context,
                    'You need to add a title.',
                  );
                  return;
                }

                if (_category == null) {
                  SnackbarHelper.showError(
                    context,
                    'You need to choose a category.',
                  );
                  return;
                }

                final memoryRepository =
                    RepositoryProvider.of<MemoryRepository>(context);

                final PlatformFile f = _file as PlatformFile;

                try {
                  final File file = File(f.path as String);

                  final model = MemoryModel(
                    title: _titleController.text,
                    categoryId: _category as int,
                    description: _descriptionController.text,
                    files: [
                      FileModel(
                        name: f.name,
                        extension: f.extension as String,
                        mimeType: "image/jpeg", // TODO: MIME TYPE
                        size: f.size,
                        typeId: 1, // TODO: DYNAMIC TYPE
                        content: await file.readAsBytes(),
                      ),
                    ],
                    dateTime: DateTime.now(),
                    saveToFilm: _saveToFilm,
                  );

                  await memoryRepository.createMemory(model).then(
                    (value) {
                      SnackbarHelper.showSuccess(
                        context,
                        'Memory persisted.',
                      );
                      _clear();
                    },
                  ).onError(
                    (error, stackTrace) {
                      SnackbarHelper.showError(
                        context,
                        'Error during Memory creating.',
                      );
                    },
                  );
                } catch (err) {
                  SnackbarHelper.showError(
                    context,
                    'Error during file reading.',
                  );
                }
              },
              child: const Text('Save Memory'),
            ),
          ],
        ),
      ),
    );
  }

  void _clear() {
    setState(() {
      _file = null;
      _category = null;
      _saveToFilm = false;
      _titleController.clear();
      _descriptionController.clear();
    });
  }

  Widget _getEditor(
    BuildContext ctx,
    IconData icon,
    String text,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(ctx).primaryColor,
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(60),
            ),
            child: Text(
              text,
              textAlign: TextAlign.center,
            ),
          ),
        )
      ],
    );
  }
}
