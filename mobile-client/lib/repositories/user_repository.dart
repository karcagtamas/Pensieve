import 'package:pensieve/dtos/user.dto.dart';
import 'package:pensieve/dtos/user_actual_film_status.dto.dart';
import 'package:pensieve/models/user.model.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class UserRepository extends AbstractRepository {
  final String segment = "User";

  UserRepository(RepositorySettings settings) : super(settings);

  Future<UserDTO?> current() {
    return get("$segment/Current", UserDTO.fromJSON);
  }

  Future<UserActualFilmStatusDTO?> hasActualFilm() {
    return get("$segment/HasActualFilm", UserActualFilmStatusDTO.fromJSON);
  }

  Future<void> update(UserModel model) {
    return put(segment, model);
  }
}
