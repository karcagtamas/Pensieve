import 'package:pensieve/dtos/memories/file_type.dto.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class FileTypeRepository extends AbstractRepository {
  final String segment = "FileType";

  FileTypeRepository(RepositorySettings settings) : super(settings);

  Future<List<FileTypeDTO>> getAllType(bool available) {
    return getList(
      segment,
      FileTypeDTO.fromJSON,
      queryParams: {
        "available": available,
      },
    );
  }

  Future<FileTypeDTO?> getType(int id) {
    return getById(segment, id, FileTypeDTO.fromJSON);
  }
}
