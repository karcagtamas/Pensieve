import 'package:pensieve/dtos/memory_maker/file.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_category_wrapper.dto.dart';
import 'package:pensieve/dtos/memory_maker/memory_decade_wrapper.dto.dart';
import 'package:pensieve/models/memory_maker/memory.model.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class MemoryRepository extends AbstractRepository {
  final String segment = "Memory";

  MemoryRepository(RepositorySettings settings) : super(settings);

  Future<List<MemoryCategoryWrapperDTO>> getCategoryList(String? searchText) {
    return getList(
      "$segment/Category",
      MemoryCategoryWrapperDTO.fromJSON,
      queryParams: {
        "searchText": searchText,
      },
    );
  }

  Future<List<MemoryDecadeWrapperDTO>> getDecadeList(String? searchText) {
    return getList(
      "$segment/Decade",
      MemoryDecadeWrapperDTO.fromJSON,
      queryParams: {
        "searchText": searchText,
      },
    );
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

  Future<void> deleteMemory(int id) {
    return delete(segment, id);
  }

  String getFileContentUrl(String id) {
    return "$baseApiHref/$segment/Mongo/File/$id/Content";
  }
}
