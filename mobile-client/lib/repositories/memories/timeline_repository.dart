import 'package:pensieve/dtos/memories/timeline.dto.dart';
import 'package:pensieve/dtos/memories/timeline_light.dto.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class TimelineRepository extends AbstractRepository {
  final String segment = "Timeline";

  TimelineRepository(super.settings);

  Future<TimelineDTO?> getTimeline(int id) =>
      getById(segment, id, TimelineDTO.fromJSON);

  Future<List<TimelineLightDTO>> getTimelineList() =>
      getList(segment, TimelineLightDTO.fromJSON);
}
