import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/components/memories/memory_viewer/memory_row_item.dart';
import 'package:pensieve/dtos/memories/memory_list.dto.dart';
import 'package:pensieve/enums/memory_type.enum.dart';

class TimelineMemoryTile extends StatelessWidget {
  final MemoryListDTO memory;
  final int timelineId;

  const TimelineMemoryTile({
    super.key,
    required this.memory,
    required this.timelineId,
  });

  @override
  Widget build(BuildContext context) {
    final navigator = BlocProvider.of<NavigatorBloc>(context);

    return Center(
      child: memory.type == MemoryType.userInitial
          ? Container()
          : MemoryRowItem(
              memory: memory,
              onTap: () => navigator.add(
                NavigateToMemoryEvent(memory.id),
              ),
            ),
    );
  }
}
