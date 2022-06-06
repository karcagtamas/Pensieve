import 'dart:convert';
import 'dart:typed_data';

import 'package:pensieve/dtos/memory_maker/file_header.dto.dart';

class FileDTO {
  late FileHeaderDTO header;
  late String id;
  late String name;
  late String extension;
  late int size;
  late Uint8List content;

  FileDTO.fromJSON(Map<String, dynamic> json) {
    header = FileHeaderDTO.fromJSON(json["header"]);
    id = json["id"];
    name = json["name"];
    extension = json["extension"];
    size = json["size"];
    content = base64.decode(json["content"]);
  }
}
