import 'package:pensieve/models/model.dart';

class RegisterModel extends AbstractModel {
  final String userName;
  final String password;
  final String email;
  final String fullName;

  RegisterModel({
    required this.userName,
    required this.password,
    required this.email,
    required this.fullName,
  });

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "userName": userName,
      "password": password,
      "email": email,
      "fullName": fullName
    };
  }
}
