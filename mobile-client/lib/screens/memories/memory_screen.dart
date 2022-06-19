import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/dtos/memory_maker/memory.dto.dart';
import 'package:pensieve/layouts/layout.helper.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

class MemoryScreen extends StatelessWidget {
  static const String routeName = "/memory";

  const MemoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final memoryRepository = RepositoryProvider.of<MemoryRepository>(context);
    final id = ModalRoute.of(context)?.settings.arguments as int;

    return Scaffold(
      appBar: LayoutHelper.buildAppBar(
        context,
        enablePop: true,
      ),
      body: FutureBuilder<MemoryDTO?>(
        future: memoryRepository.getMemory(id),
        builder: (context, snapshot) {
          return Center(
            child: Text(snapshot.data?.title ?? ''),
          );
        },
      ),
    );
  }
}
