import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mime/mime.dart';
import 'package:pensieve/blocs/memories/memory_maker_bloc/memory_maker_bloc.dart';
import 'package:pensieve/components/common/inputs/basic_checkbox.dart';
import 'package:pensieve/components/common/inputs/basic_input.dart';
import 'package:pensieve/components/common/inputs/basic_select.dart';
import 'package:pensieve/components/memories/file_handler.dart';
import 'package:pensieve/dtos/memories/memory_category.dto.dart';
import 'package:pensieve/helpers/snackbar.helper.dart';
import 'package:pensieve/layouts/layout.helper.dart';
import 'package:pensieve/models/memory_maker/file.model.dart';
import 'package:pensieve/models/memory_maker/memory.model.dart';
import 'package:pensieve/repositories/memories/memory_category_repository.dart';

class MemoryMakerScreen extends StatefulWidget {
  static const String routeName = "/memory-maker";

  const MemoryMakerScreen({Key? key}) : super(key: key);

  @override
  State<MemoryMakerScreen> createState() => _MemoryMakerScreenState();
}

class _MemoryMakerScreenState extends State<MemoryMakerScreen> {
  int? _category;
  bool _saveToFilm = false;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  List<AddedFile> _files = [];

  @override
  Widget build(BuildContext context) {
    final categoryRepository =
        RepositoryProvider.of<MemoryCategoryRepository>(context);
    final timelineId = ModalRoute.of(context)?.settings.arguments as int;

    return Scaffold(
      appBar: LayoutHelper.buildAppBar(context, enablePop: true),
      body: SingleChildScrollView(
        child: BlocListener<MemoryMakerBloc, MemoryMakerState>(
          listener: (ctx, state) {
            if (state is MemoryMakerFailure) {
              SnackbarHelper.showError(
                ctx,
                'Error during Memory creating.',
              );
            } else if (state is MemoryMakerSuccess) {
              SnackbarHelper.showSuccess(
                ctx,
                'Memory persisted.',
              );

              BlocProvider.of<MemoryMakerBloc>(ctx).add(MemoryMakerReseted());
            } else if (state is MemoryMakerInitial) {
              _clear();
            }
          },
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.only(bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  FileHandler(
                    files: _files,
                    onUpdate: (files) {
                      setState(() {
                        _files = files;
                      });
                    },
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
                  /*const SizedBox(
                      height: 20,
                    ),
                    _getEditor(context, Icons.mic, "Add your voice to it"),*/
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
                        value: _category,
                      );
                    },
                  ),
                  /*const SizedBox(
                    height: 20,
                  ),
                  BasicCheckbox(
                    label: 'Save to my Film',
                    value: _saveToFilm,
                    onChanged: (v) {
                      if (v != null) {
                        setState(() {
                          _saveToFilm = v;
                        });
                      }
                    },
                  ),*/
                  const SizedBox(
                    height: 20,
                  ),
                  BlocBuilder<MemoryMakerBloc, MemoryMakerState>(
                    builder: (context, state) {
                      return state is MemoryMakerLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            )
                          : ElevatedButton(
                              onPressed: () =>
                                  _savedButtonPressed(context, timelineId),
                              child: const Text('Save Memory'),
                            );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _savedButtonPressed(BuildContext ctx, int timelineId) async {
    if (_files.isEmpty) {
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

    final model = MemoryModel(
      timelineId: timelineId,
      title: _titleController.text,
      categoryId: _category as int,
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      files: _files
          .map((x) => FileModel(
                name: x.file.name,
                extension: x.file.extension as String,
                mimeType: lookupMimeType(x.file.path as String) as String,
                size: x.file.size,
                typeId: x.fileType.id,
                content: x.file.bytes as Uint8List,
              ))
          .toList(),
      dateTime: DateTime.now(),
      saveToFilm: _saveToFilm,
    );

    BlocProvider.of<MemoryMakerBloc>(ctx)
        .add(MemoryMakerSaveButtonPressed(model));
  }

  void _clear() {
    setState(() {
      _files = [];
      _category = null;
      _saveToFilm = false;
      _titleController.clear();
      _descriptionController.clear();
    });
  }
}
