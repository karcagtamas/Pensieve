import 'package:pensieve/models/model.dart';

class LoginModel extends AbstractModel {
  final String userName;
  final String password;

  LoginModel({
    required this.userName,
    required this.password,
  });

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "userName": userName,
      "password": password,
    };
  }
}
