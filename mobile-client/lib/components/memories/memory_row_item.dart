import 'package:flutter/material.dart';
import 'package:pensieve/dtos/memory_maker/memory_list.dto.dart';

class MemoryRowItem extends StatelessWidget {
  final MemoryListDTO memory;

  const MemoryRowItem({
    Key? key,
    required this.memory,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 140,
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: Theme.of(context).primaryColor,
        ),
      ),
      child: Center(child: Text(memory.title)),
    );
  }
}
