import 'package:pensieve/dtos/memory_maker/extension.dto.dart';

class FileTypeDTO {
  late int id;
  late String title;
  late List<ExtensionDTO> extensions;

  FileTypeDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    extensions = (json["extensions"] as List)
        .map((e) => ExtensionDTO.fromJSON(e))
        .toList();
  }
}
