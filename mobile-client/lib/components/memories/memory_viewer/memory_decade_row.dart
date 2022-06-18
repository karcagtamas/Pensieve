import 'package:flutter/material.dart';
import 'package:pensieve/components/memories/memory_viewer/memory_row_item.dart';
import 'package:pensieve/dtos/memory_maker/memory_decade_wrapper.dto.dart';

class MemoryDecadeRow extends StatelessWidget {
  final MemoryDecadeWrapperDTO group;

  const MemoryDecadeRow({
    Key? key,
    required this.group,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                group.decade.title,
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).primaryColor,
              ),
            ],
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: group.memories
                  .map(
                    (e) => MemoryRowItem(memory: e),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
