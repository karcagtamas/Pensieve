import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_swipe_detector/flutter_swipe_detector.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/dtos/memories/timeline_light.dto.dart';

import 'memory_timeline.dart';

class TimelineSwitcher extends StatefulWidget {
  final List<TimelineLightDTO> timelines;

  const TimelineSwitcher({
    super.key,
    required this.timelines,
  });

  @override
  State<TimelineSwitcher> createState() => _TimelineSwitcherState();
}

class _TimelineSwitcherState extends State<TimelineSwitcher> {
  TimelineLightDTO? selected;

  @override
  Widget build(BuildContext context) {
    final navigator = BlocProvider.of<NavigatorBloc>(context);

    if (selected == null) {
      if (widget.timelines.isNotEmpty) {
        selected = widget.timelines.first;
      } else {
        return const Center(
          child: Text('You do not have any timeline.'),
        );
      }
    }

    final timeline = selected!;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...widget.timelines.map((e) {
              return Container(
                height: 8,
                width: 8,
                margin: const EdgeInsets.symmetric(
                  horizontal: 4.0,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: e.id == timeline.id
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
                ),
              );
            })
          ],
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          selected?.title ?? '',
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Flexible(
          child: SwipeDetector(
            onSwipeLeft: (offset) {
              var index = widget.timelines
                  .indexWhere((element) => element.id == timeline.id);

              if (index < widget.timelines.length - 1) {
                setState(() {
                  selected = widget.timelines.elementAt(index + 1);
                });
              }
            },
            onSwipeRight: ((offset) {
              var index = widget.timelines
                  .indexWhere((element) => element.id == timeline.id);

              if (index > 0) {
                setState(() {
                  selected = widget.timelines.elementAt(index - 1);
                });
              }
            }),
            child: MemoryTimeline(
              timeline: timeline,
              add: () => navigator.add(
                NavigateToMemoryMakerEvent(
                  timeline.id,
                  () => setState(() => {}),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
