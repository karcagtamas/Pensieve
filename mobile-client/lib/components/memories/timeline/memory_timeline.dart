import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pensieve/components/memories/timeline/timeline_memory_add.dart';
import 'package:pensieve/components/memories/timeline/timeline_memory_tile.dart';
import 'package:pensieve/dtos/memories/memory_list.dto.dart';
import 'package:pensieve/dtos/memories/timeline.dto.dart';
import 'package:pensieve/dtos/memories/timeline_light.dto.dart';
import 'package:pensieve/enums/memory_type.enum.dart';
import 'package:pensieve/repositories/memories/timeline_repository.dart';
import 'package:timelines/timelines.dart';

class MemoryTimeline extends StatelessWidget {
  final TimelineLightDTO timeline;
  final Function() add;

  const MemoryTimeline({
    super.key,
    required this.timeline,
    required this.add,
  });

  @override
  Widget build(BuildContext context) {
    final TimelineRepository timelineRepository =
        RepositoryProvider.of<TimelineRepository>(context);

    return FutureBuilder<TimelineDTO?>(
      future: timelineRepository.getTimeline(timeline.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done ||
            !snapshot.hasData) {
          return CircularProgressIndicator(
            color: Theme.of(context).primaryColor,
          );
        }

        var memories = snapshot.data?.memories ?? List.empty();

        return Timeline.tileBuilder(
          theme: TimelineThemeData(
            direction: Axis.vertical,
            color: Theme.of(context).primaryColor,
            indicatorTheme: IndicatorThemeData(
              position: 0,
              color: Theme.of(context).primaryColor,
            ),
            connectorTheme: const ConnectorThemeData(
              thickness: 4,
            ),
          ),
          builder: TimelineTileBuilder.connected(
            indicatorBuilder: (context, index) {
              if (index == 0) {
                return _buildIconIndicator(Icons.timelapse);
              }

              if (_getShifted(memories, index).type == MemoryType.userInitial) {
                return _buildIconIndicator(Icons.cake);
              }

              return OutlinedDotIndicator(
                backgroundColor: Theme.of(context).primaryColorLight,
                borderWidth: 3,
                size: 22,
              );
            },
            connectorBuilder: (context, index, type) {
              Color? color;
              if (index + 1 < memories.length - 1) {
                color = Theme.of(context).primaryColor;
              }
              return SolidLineConnector(
                color: color,
              );
            },
            itemCount: memories.length + 1,
            contentsAlign: ContentsAlign.alternating,
            contentsBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  index == 0
                      ? _buildIndicatorTitle(
                          'Now',
                          TextAlign.left,
                          _buildTitleStyle(context, 20),
                          padding: 8,
                        )
                      : _buildIndicatorMemoryTitle(
                          _getShifted(memories, index),
                          index % 2 == 1 ? TextAlign.right : TextAlign.left,
                          context,
                        ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Align(
                      alignment: index % 2 == 1
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: index == 0
                          ? TimelineMemoryAdd(onClick: add)
                          : TimelineMemoryTile(
                              timelineId: timeline.id,
                              memory: _getShifted(memories, index),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  TextStyle _buildTitleStyle(BuildContext ctx, double size) {
    return TextStyle(
      fontWeight: FontWeight.bold,
      color: Theme.of(ctx).primaryColor,
      fontSize: size,
    );
  }

  MemoryListDTO _getShifted(List<MemoryListDTO> memories, int index) {
    return memories[index - 1];
  }

  Widget _buildIconIndicator(IconData iconData) {
    return DotIndicator(
      size: 44,
      child: Center(
        child: Icon(
          iconData,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildIndicatorMemoryTitle(
    MemoryListDTO memory,
    TextAlign align,
    BuildContext ctx,
  ) {
    bool isInitial = memory.type == MemoryType.userInitial;

    return _buildIndicatorTitle(
      DateFormat(
        isInitial ? "yyyy-MM-dd" : "yyyy-MM-dd HH:mm",
      ).format(
        memory.dateTime,
      ),
      align,
      _buildTitleStyle(
        ctx,
        isInitial ? 20 : 14,
      ),
      padding: isInitial ? 8 : 1,
    );
  }

  Widget _buildIndicatorTitle(
    String title,
    TextAlign align,
    TextStyle style, {
    double? padding,
  }) {
    return Padding(
      padding: EdgeInsets.only(top: padding ?? 0),
      child: SizedBox(
        width: double.infinity,
        child: Text(
          title,
          textAlign: align,
          style: style,
        ),
      ),
    );
  }
}
