import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/components/memories/timeline/timeline_memory_tile.dart';
import 'package:pensieve/dtos/memories/timeline.dto.dart';
import 'package:pensieve/repositories/memories/timeline_repository.dart';
import 'package:timelines/timelines.dart';

class TimelineScreen extends StatelessWidget {
  final int timelineId = 1;

  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final timelineRepository =
        RepositoryProvider.of<TimelineRepository>(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: FutureBuilder<TimelineDTO?>(
                future: timelineRepository.getTimeline(1),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return CircularProgressIndicator(
                      color: Theme.of(context).primaryColor,
                    );
                  }

                  var memories = snapshot.data?.memories ?? List.empty();

                  return Timeline.tileBuilder(
                    theme: TimelineThemeData(
                      direction: Axis.vertical,
                      color: Theme.of(context).primaryColor,
                    ),
                    builder: TimelineTileBuilder.fromStyle(
                      itemCount: memories.length + 1,
                      contentsAlign: ContentsAlign.alternating,
                      contentsBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.all(20),
                        child: index == 0
                            ? TimelineMemoryTile(
                                timelineId: timelineId,
                              )
                            : TimelineMemoryTile(
                                timelineId: timelineId,
                                memory: memories[index - 1],
                              ),
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
