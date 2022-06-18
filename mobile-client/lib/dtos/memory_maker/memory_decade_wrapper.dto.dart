import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_decade.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_list.dto.dart';

class MemoryDecadeWrapperDTO {
  late MemoryDecadeDTO decade;
  late List<MemoryListDTO> memories;

  MemoryDecadeWrapperDTO.fromJSON(Map<String, dynamic> json) {
    decade = MemoryDecadeDTO.fromJSON(json["decade"]);
    memories = (json["memories"] as List)
        .map((e) => MemoryListDTO.fromJSON(e))
        .toList();
  }
}
