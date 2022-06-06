import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_list.dto.dart';

class MemoryWrapperDTO {
  late MemoryCategoryDTO category;
  late List<MemoryListDTO> memories;

  MemoryWrapperDTO.fromJSON(Map<String, dynamic> json) {
    category = MemoryCategoryDTO.fromJSON(json["category"]);
    memories = (json["userName"] as List)
        .map((e) => MemoryListDTO.fromJSON(e))
        .toList();
  }
}
