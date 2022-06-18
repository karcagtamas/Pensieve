import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_list.dto.dart';

class MemoryCategoryWrapperDTO {
  late MemoryCategoryDTO category;
  late List<MemoryListDTO> memories;

  MemoryCategoryWrapperDTO.fromJSON(Map<String, dynamic> json) {
    category = MemoryCategoryDTO.fromJSON(json["category"]);
    memories = (json["memories"] as List)
        .map((e) => MemoryListDTO.fromJSON(e))
        .toList();
  }
}
