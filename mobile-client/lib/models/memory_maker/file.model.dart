import 'dart:convert';
import 'dart:typed_data';

import 'package:pensieve/models/model.dart';

class FileModel extends AbstractModel {
  final String name;
  final String extension;
  final String mimeType;
  final int size;
  final int typeId;
  final Uint8List content;

  FileModel({
    required this.name,
    required this.extension,
    required this.mimeType,
    required this.size,
    required this.typeId,
    required this.content,
  });

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "name": name,
      "extension": extension,
      "mimeType": mimeType,
      "size": size,
      "typeId": typeId,
      "content": base64.encode(content),
    };
  }
}
