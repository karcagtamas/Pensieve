import 'package:pensieve/dtos/memory_maker/file_type.dto.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class FileTypeRepository extends AbstractRepository {
  final String segment = "FileType";

  FileTypeRepository(RepositorySettings settings) : super(settings);

  Future<List<FileTypeDTO>> getAllType() {
    return getList(segment, FileTypeDTO.fromJSON);
  }

  Future<FileTypeDTO?> getType(int id) {
    return getById(segment, id, FileTypeDTO.fromJSON);
  }
}
