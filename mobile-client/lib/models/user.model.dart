import 'package:pensieve/models/model.dart';

class UserModel extends AbstractModel {
  final String userName;

  UserModel({required this.userName});

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "userName": userName,
    };
  }
}
