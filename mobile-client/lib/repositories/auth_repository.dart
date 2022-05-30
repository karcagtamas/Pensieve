import 'package:pensieve/dtos/auth/token.dto.dart';
import 'package:pensieve/helpers/storage.helper.dart';
import 'package:pensieve/models/auth/login.model.dart';
import 'package:pensieve/models/auth/logout.model.dart';
import 'package:pensieve/models/auth/register.model.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class AuthRepository extends AbstractRepository {
  final String segment = "Auth";

  AuthRepository(RepositorySettings settings) : super(settings);

  Future<bool> hasToken() async {
    var value = await StorageHelper.getAccessToken();
    return value != null;
  }

  Future<void> persistToken(TokenDTO dto) async {
    await StorageHelper.setAccessToken(dto.accessToken);
    await StorageHelper.setRefreshToken(dto.refreshToken);
    await StorageHelper.setUserId(dto.userId);
    await StorageHelper.setClientId(dto.clientId);
  }

  Future<void> deleteToken() async {
    await StorageHelper.removeAccessToken();
    await StorageHelper.removeRefreshToken();
    await StorageHelper.removeUserId();
    await StorageHelper.removeClientId();
  }

  Future<TokenDTO> login(LoginModel model) async {
    return postWithResult("$segment/Login", model, TokenDTO.fromJSON);
  }

  Future<void> register(RegisterModel model) {
    return post("$segment/Register", model);
  }

  Future<void> logout() async {
    return put(
      "$segment/Logout",
      LogoutModel(
        clientId: await StorageHelper.getClientId() ?? "",
      ),
    );
  }
}
