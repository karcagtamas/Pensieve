import 'package:file_picker/file_picker.dart';
import 'package:pensieve/dtos/memory_maker/file_type.dto.dart';

class MimeHelper {
  static Map<String, List<String>> fileTypes = {
    "image/jpeg": ["jpg", "jpeg"],
    "image/png": ["png"],
    "image/gif": ["gif"],
  };
  static Map<int, FileType> maps = {
    1: FileType.image,
  };

  static FileType getFileType(FileTypeDTO dto) {
    return maps[dto.id] ?? FileType.any;
  }

  static List<String> getExtensions(FileTypeDTO dto) {
    return dto.extensions
        .map((e) => e.mimeType)
        .map((e) => fileTypes[e] ?? List.empty())
        .expand((element) => element)
        .toList();
  }
}
