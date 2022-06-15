import 'package:pensieve/dtos/memory_maker/file_light.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';

class MemoryListDTO {
  late int id;
  late String title;
  late MemoryCategoryDTO category;
  late DateTime? dateTime;
  late FileLightDTO file;

  MemoryListDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    category = MemoryCategoryDTO.fromJSON(json["category"]);
    dateTime = DateTime.parse(json["dateTime"]);
    file = FileLightDTO.fromJSON(json["file"]);
  }
}
