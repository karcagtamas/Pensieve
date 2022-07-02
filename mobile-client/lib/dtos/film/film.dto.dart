import 'dart:convert';
import 'dart:typed_data';

import 'package:pensieve/dtos/film/film_header.dto.dart';

class FilmDTO {
  late FilmHeaderDTO header;
  late String id;
  late String name;
  late String extension;
  late String mimeType;
  late int size;
  late Uint8List content;

  FilmDTO.fromJSON(Map<String, dynamic> json) {
    header = FilmHeaderDTO.fromJSON(json["header"]);
    id = json["id"];
    name = json["name"];
    extension = json["extension"];
    mimeType = json["mimeType"];
    size = json["size"];
    content = base64.decode(json["content"]);
  }
}
