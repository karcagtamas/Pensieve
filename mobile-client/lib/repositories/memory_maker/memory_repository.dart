import 'package:pensieve/dtos/memory_maker/file.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_wrapper.dto.dart';
import 'package:pensieve/models/memory_maker/memory.model.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class MemoryRepository extends AbstractRepository {
  final String segment = "Memory";

  MemoryRepository(RepositorySettings settings) : super(settings);

  Future<List<MemoryWrapperDTO>> getMemories() {
    return getList(segment, MemoryWrapperDTO.fromJSON);
  }

  Future<MemoryDTO?> getMemory(int id) {
    return getById(segment, id, MemoryDTO.fromJSON);
  }

  Future<void> createMemory(MemoryModel model) {
    return post(segment, model);
  }

  Future<List<FileDTO>> getFiles(int id) {
    return getList("$segment/$id/File", FileDTO.fromJSON);
  }

  Future<FileDTO> getFile(int id, String content) {
    return get("$segment/$id/File/$content", FileDTO.fromJSON);
  }

  Future<FileDTO> getFileById(String id) {
    return get("$segment/Mongo/File/$id", FileDTO.fromJSON);
  }

  String getFileContentUrl(String id) {
    return "$baseApiHref/$segment/Mongo/File/$id/Content";
  }
}
