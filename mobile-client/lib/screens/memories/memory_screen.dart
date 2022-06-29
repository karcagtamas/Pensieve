import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/components/memories/memory_data_image.dart';
import 'package:pensieve/dtos/memory_maker/memory.dto.dart';
import 'package:pensieve/helpers/confirm.helper.dart';
import 'package:pensieve/helpers/snackbar.helper.dart';
import 'package:pensieve/layouts/layout.helper.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';
import 'package:pensieve/router/routes.dart';

class MemoryScreen extends StatefulWidget {
  static const String routeName = "/memory";

  const MemoryScreen({Key? key}) : super(key: key);

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> {
  bool deleteInProgress = false;

  @override
  Widget build(BuildContext context) {
    final memoryRepository = RepositoryProvider.of<MemoryRepository>(context);
    final id = ModalRoute.of(context)?.settings.arguments as int;

    return Scaffold(
      appBar: LayoutHelper.buildAppBar(
        context,
        enablePop: true,
      ),
      body: SingleChildScrollView(
        child: FutureBuilder<MemoryDTO?>(
          future: memoryRepository.getMemory(id),
          builder: (context, snapshot) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(
                          left: 8,
                        ),
                        child: Text(
                          snapshot.data?.title ?? '',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.remove_red_eye,
                          color: Theme.of(context).primaryColor,
                        ),
                        padding: const EdgeInsets.all(4),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  getDataBoxWidget(
                    context,
                    'Description',
                    snapshot.data?.description,
                  ),
                  getDataBoxWidget(
                    context,
                    'Creation',
                    snapshot.data == null
                        ? null
                        : DateFormat("yyyy-MM-dd hh:mm:ss")
                            .format(snapshot.data!.dateTime),
                  ),
                  getDataBoxWidget(
                    context,
                    'Category',
                    snapshot.data?.category.name,
                  ),
                  Container(
                    child: getTitleWidget(context, 'Files'),
                  ),
                  ...(snapshot.data?.files ?? []).map(
                    (x) => Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      child: MemoryDataImage(
                        file: x,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Divider(
                    color: Theme.of(context).errorColor,
                    thickness: 2,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          ConfirmHelper.showConfirm(
                            context,
                            "Are you sure want to remove this Memory?",
                          ).then((value) {
                            if (value != null && value == true) {
                              setState(() {
                                deleteInProgress = true;
                              });
                              memoryRepository.deleteMemory(id).then((value) {
                                final navigator =
                                    BlocProvider.of<NavigatorBloc>(context);
                                SnackbarHelper.showSuccess(
                                  context,
                                  "Memory successfully deleted",
                                );
                                navigator.add(
                                  const NavigateToMainEvent(
                                    route: RouteKey.Memories,
                                  ),
                                );
                              }).catchError((_) {
                                SnackbarHelper.showError(
                                  context,
                                  "Error during memory deleting",
                                );

                                setState(() {
                                  deleteInProgress = false;
                                });
                              });
                            }
                          });
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            Theme.of(context).errorColor,
                          ),
                          foregroundColor: MaterialStateProperty.all(
                            Colors.white,
                          ),
                        ),
                        child: deleteInProgress
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text('Delete'),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget getDataBoxWidget(BuildContext ctx, String title, String? value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          getTitleWidget(ctx, title),
          const SizedBox(
            height: 4,
          ),
          Container(
            padding: const EdgeInsets.only(left: 12),
            child: Text(value ?? 'N/A'),
          ),
        ],
      ),
    );
  }

  Widget getTitleWidget(BuildContext ctx, String title) {
    return Text(
      '$title:',
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Theme.of(ctx).primaryColor,
      ),
      textAlign: TextAlign.left,
    );
  }
}
