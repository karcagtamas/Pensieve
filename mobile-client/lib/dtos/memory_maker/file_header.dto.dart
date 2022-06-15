import 'package:pensieve/dtos/memory_maker/file_type_light.dto.dart';

class FileHeaderDTO {
  late String id;
  late FileTypeLightDTO fileType;
  late bool isNarration;
  late bool isMain;
  late DateTime creation;
  late String fileStoreId;

  FileHeaderDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    fileType = FileTypeLightDTO.fromJSON(json["fileType"]);
    isNarration = json["isNarration"];
    isMain = json["isMain"];
    creation = DateTime.parse(json["creation"]);
    fileStoreId = json["fileStoreId"];
  }
}
