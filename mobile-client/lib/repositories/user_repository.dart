import 'package:pensieve/configurations/app_config.dart';
import 'package:pensieve/dtos/user.dto.dart';
import 'package:pensieve/models/user.model.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class UserRepository extends AbstractRepository {
  final String segment = "users";

  UserRepository(AppConfig appConfig) : super(appConfig);

  Future<UserDTO?> current() {
    return get("$segment/current", UserDTO.fromJSON);
  }

  Future<void> update(UserModel model) {
    return put(segment, model);
  }
}
