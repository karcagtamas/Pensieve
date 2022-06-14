import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';

class MemoryListDTO {
  late int id;
  late String title;
  late MemoryCategoryDTO category;
  late DateTime? dateTime;

  MemoryListDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    category = MemoryCategoryDTO.fromJSON(json["category"]);
    dateTime = DateTime.parse(json["dateTime"]);
  }
}
