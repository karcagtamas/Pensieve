import 'package:dio/dio.dart';
import 'package:pensieve/configurations/app_config.dart';
import 'package:pensieve/models/register.model.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class AuthRepository extends AbstractRepository {
  final String segment = "Auth";

  AuthRepository(AppConfig appConfig) : super(appConfig);

  Future<bool> hasToken() async {
    var value = await storage.read(key: tokenKey);
    if (value != null) {
      return true;
    } else {
      return false;
    }
  }

  Future<void> peristToken(String token) async {
    await storage.write(key: tokenKey, value: token);
  }

  Future<void> deleteToken() async {
    storage.delete(key: tokenKey);
    storage.deleteAll();
  }

  Future<String> login(String userName, String password) async {
    Response response = await dio.post(
      '$baseApiHref/$segment/Login',
      data: {"UserName": userName, "Password": password},
    );

    return response.data["Result"]["accessToken"];
  }

  Future<void> register(RegisterModel model) {
    return post("$segment/Register", model);
  }
}
