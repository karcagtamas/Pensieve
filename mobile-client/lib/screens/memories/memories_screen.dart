import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/components/common/basic_input.dart';
import 'package:pensieve/components/common/icon_switch.dart';
import 'package:pensieve/components/memories/memory_viewer/memory_category_row.dart';
import 'package:pensieve/components/memories/memory_viewer/memory_decade_row.dart';
import 'package:pensieve/dtos/memory_maker/memory_category_wrapper.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_decade_wrapper.dto.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

class MemoriesScreen extends StatefulWidget {
  const MemoriesScreen({Key? key}) : super(key: key);

  @override
  State<MemoriesScreen> createState() => _MemoriesScreenState();
}

class _MemoriesScreenState extends State<MemoriesScreen> {
  final searchController = TextEditingController();

  bool isCategory = true;

  @override
  Widget build(BuildContext context) {
    final memoryRepository = RepositoryProvider.of<MemoryRepository>(context);

    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.only(bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                      ),
                      child: BasicInput(
                        textEditingController: searchController,
                        labelText: "Search",
                        prefixIcon: const Icon(Icons.search),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 40,
                  ),
                  IconSwitch(
                      value: isCategory,
                      active: Icon(
                        Icons.category,
                        color: Theme.of(context).primaryColor,
                      ),
                      inactive: Icon(
                        Icons.numbers,
                        color: Theme.of(context).primaryColor,
                      ),
                      onChanged: (val) {
                        setState(() {
                          isCategory = val;
                        });
                      }),
                ],
              ),
            ),
            isCategory
                ? FutureBuilder<List<MemoryCategoryWrapperDTO>>(
                    future: memoryRepository.getCategoryList(),
                    builder: (ctx, snapshot) {
                      if (snapshot.connectionState != ConnectionState.done) {
                        return _buildLoading(context);
                      }

                      if (snapshot.data == null || snapshot.data!.isEmpty) {
                        return _buildNoData();
                      }

                      return Column(
                        children: (snapshot.data ?? List.empty())
                            .map(
                              (e) => MemoryCategoryRow(
                                group: e,
                              ),
                            )
                            .toList(),
                      );
                    },
                  )
                : FutureBuilder<List<MemoryDecadeWrapperDTO>>(
                    future: memoryRepository.getDecadeList(),
                    builder: (ctx, snapshot) {
                      if (snapshot.connectionState != ConnectionState.done) {
                        return _buildLoading(context);
                      }

                      if (snapshot.data == null || snapshot.data!.isEmpty) {
                        return _buildNoData();
                      }

                      return Column(
                        children: (snapshot.data ?? List.empty())
                            .map(
                              (e) => MemoryDecadeRow(
                                group: e,
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading(BuildContext ctx) {
    return Center(
      child: CircularProgressIndicator(
        color: Theme.of(ctx).primaryColor,
      ),
    );
  }

  Widget _buildNoData() {
    return const Center(
      child: Text('You does not have any data.'),
    );
  }
}
