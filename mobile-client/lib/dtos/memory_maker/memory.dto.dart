import 'package:pensieve/dtos/memory_maker/file_header.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';

class MemoryDTO {
  late int id;
  late String title;
  late MemoryCategoryDTO category;
  late DateTime? dateTime;
  late String? place;
  late String? musicLink;
  late String? tags;
  late String? emotions;
  late String? description;
  late List<FileHeaderDTO> files;

  MemoryDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    category = MemoryCategoryDTO.fromJSON(json["category"]);
    dateTime = DateTime.parse(json["dateTime"]);
    place = json["place"];
    musicLink = json["musicLink"];
    tags = json["tags"];
    emotions = json["emotions"];
    description = json["description"];
    files =
        (json["files"] as List).map((e) => FileHeaderDTO.fromJSON(e)).toList();
  }
}
