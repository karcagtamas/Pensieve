import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/dtos/memories/memory_list.dto.dart';
import 'package:pensieve/helpers/storage.helper.dart';
import 'package:pensieve/repositories/memories/memory_repository.dart';

class MemoryRowItem extends StatefulWidget {
  final MemoryListDTO memory;
  final void Function() onTap;
  final double horizontalMargin;

  const MemoryRowItem({
    Key? key,
    required this.memory,
    required this.onTap,
    this.horizontalMargin = 4.0,
  }) : super(key: key);

  @override
  State<MemoryRowItem> createState() => _MemoryRowItemState();
}

class _MemoryRowItemState extends State<MemoryRowItem> {
  final GlobalKey _imageKey = GlobalKey();
  double? _childWith;

  @override
  Widget build(BuildContext context) {
    final memoryRepository = RepositoryProvider.of<MemoryRepository>(context);

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        height: 100,
        margin: EdgeInsets.symmetric(horizontal: widget.horizontalMargin),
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

            WidgetsBinding.instance.addPostFrameCallback((_) {
              final RenderObject? renderBox =
                  _imageKey.currentContext?.findRenderObject();

              if (renderBox != null) {
                if (renderBox is RenderBox) {
                  final size = renderBox.size;

                  setState(() {
                    _childWith = size.width;
                  });
                }
              }
            });

            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                children: [
                  Positioned(
                    key: _imageKey,
                    child: widget.memory.file == null
                        ? Image.asset("assets/image-placeholder.png")
                        : Image.network(
                            memoryRepository.getFileContentUrl(
                              widget.memory.file?.id ?? "",
                            ),
                            height: 100,
                            fit: BoxFit.cover,
                            headers: memoryRepository.getHeaders(
                              snapshot.data,
                            ),
                            loadingBuilder: (ctx, child, loading) {
                              if (loading == null) {
                                return child;
                              }

                              return SizedBox(
                                width: 100,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: Theme.of(ctx).primaryColor,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: _childWith == null
                          ? 50
                          : _childWith! >= 12
                              ? _childWith! - 12
                              : 0,
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(left: 4, top: 4),
                      padding: const EdgeInsets.symmetric(
                        vertical: 2,
                        horizontal: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        widget.memory.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color.fromRGBO(255, 255, 255, .7),
                          fontSize: 12,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
