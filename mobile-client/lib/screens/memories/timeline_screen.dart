import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/components/memories/timeline/memory_timeline.dart';
import 'package:pensieve/dtos/memories/timeline_light.dto.dart';
import 'package:pensieve/repositories/memories/timeline_repository.dart';

class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key});

  @override
  State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  @override
  Widget build(BuildContext context) {
    final timelineRepository =
        RepositoryProvider.of<TimelineRepository>(context);
    final navigator = BlocProvider.of<NavigatorBloc>(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: FutureBuilder<List<TimelineLightDTO>>(
              future: timelineRepository.getTimelineList(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: Theme.of(context).primaryColor,
                    ),
                  );
                }

                if (!snapshot.hasData || (snapshot.data?.length ?? 0) == 0) {
                  return const Center(
                    child: Text(
                        'You do not have any timeline yet. Create one. :)'),
                  );
                }

                TimelineLightDTO timeline = snapshot.data!.first;

                return MemoryTimeline(
                  timeline: timeline,
                  add: () => navigator.add(
                    NavigateToMemoryMakerEvent(
                      timeline.id,
                      () => setState(() => {}),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
