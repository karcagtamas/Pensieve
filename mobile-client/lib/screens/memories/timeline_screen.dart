import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/components/memories/timeline/timeline_switcher.dart';
import 'package:pensieve/dtos/memories/timeline_light.dto.dart';
import 'package:pensieve/repositories/memories/timeline_repository.dart';

class TimelineScreen extends StatelessWidget {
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

                return TimelineSwitcher(timelines: snapshot.data!);
              },
            ),
          ),
        ],
      ),
    );
  }
}
