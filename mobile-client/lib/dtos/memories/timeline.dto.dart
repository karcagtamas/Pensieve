import 'package:pensieve/dtos/memories/timeline_light.dto.dart';

import 'memory.dto.dart';

class TimelineDTO extends TimelineLightDTO {
  late List<MemoryDTO> memories;

  TimelineDTO.fromJSON(Map<String, dynamic> json) : super.fromJSON(json) {
    memories =
        (json["memories"] as List).map((e) => MemoryDTO.fromJSON(e)).toList();
  }
}
