import 'package:pensieve/dtos/memory_maker/memory_category.dto.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class MemoryCategoryRepository extends AbstractRepository {
  final String segment = "MemoryCategory";

  MemoryCategoryRepository(RepositorySettings settings) : super(settings);

  Future<List<MemoryCategoryDTO>> getAllCategory() {
    return getList(segment, MemoryCategoryDTO.fromJSON);
  }

  Future<MemoryCategoryDTO?> getCategory(int id) {
    return getById(segment, id, MemoryCategoryDTO.fromJSON);
  }
}
