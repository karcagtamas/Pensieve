import 'package:pensieve/models/model.dart';

class RegisterModel extends AbstractModel {
  final String userName;
  final String password;
  final String email;
  final String fullName;
  final DateTime birthday;

  RegisterModel({
    required this.userName,
    required this.password,
    required this.email,
    required this.fullName,
    required this.birthday,
  });

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "userName": userName,
      "password": password,
      "email": email,
      "fullName": fullName,
      "birthday": birthday.toIso8601String(),
    };
  }
}
