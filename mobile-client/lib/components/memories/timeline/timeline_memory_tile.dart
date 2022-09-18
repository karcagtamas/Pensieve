import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/components/memories/memory_viewer/memory_row_item.dart';
import 'package:pensieve/dtos/memories/memory_list.dto.dart';

class TimelineMemoryTile extends StatelessWidget {
  final MemoryListDTO? memory;
  final int timelineId;

  const TimelineMemoryTile({
    super.key,
    this.memory,
    required this.timelineId,
  });

  @override
  Widget build(BuildContext context) {
    final navigator = BlocProvider.of<NavigatorBloc>(context);

    if (memory == null) {
      return GestureDetector(
        onTap: () {
          navigator.add(NavigateToMemoryMakerEvent(timelineId));
        },
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Text('Now'),
              Icon(Icons.add),
            ],
          ),
        ),
      );
    } else {
      return SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              DateFormat("yyyy-MM-dd hh:mm:ss").format(memory!.dateTime),
            ),
            MemoryRowItem(
              memory: memory!,
              onTap: () => navigator.add(
                NavigateToMemoryEvent(
                  memory!.id,
                ),
              ),
            )
          ],
        ),
      );
    }
  }
}
