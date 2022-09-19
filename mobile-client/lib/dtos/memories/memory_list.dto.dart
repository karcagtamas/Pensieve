import 'package:pensieve/dtos/memories/file_light.dto.dart';
import 'package:pensieve/dtos/memories/memory_category.dto.dart';
import 'package:pensieve/enums/memory_type.enum.dart';

class MemoryListDTO {
  late int id;
  late String title;
  late MemoryCategoryDTO category;
  late DateTime dateTime;
  late MemoryType type;
  late FileLightDTO? file;

  MemoryListDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    category = MemoryCategoryDTO.fromJSON(json["category"]);
    dateTime = DateTime.parse(json["dateTime"]);
    type = MemoryType.values[json["type"]];
    file = json["file"] != null ? FileLightDTO.fromJSON(json["file"]) : null;
  }
}
