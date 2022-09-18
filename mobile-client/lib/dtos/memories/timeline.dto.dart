import 'package:pensieve/dtos/memories/memory_list.dto.dart';
import 'package:pensieve/dtos/memories/timeline_light.dto.dart';

class TimelineDTO extends TimelineLightDTO {
  late List<MemoryListDTO> memories;

  TimelineDTO.fromJSON(Map<String, dynamic> json) : super.fromJSON(json) {
    memories = (json["memories"] as List)
        .map((e) => MemoryListDTO.fromJSON(e))
        .toList();
  }
}
