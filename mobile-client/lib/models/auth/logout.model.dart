import 'package:pensieve/models/model.dart';

class LogoutModel extends AbstractModel {
  final String clientId;

  LogoutModel({
    required this.clientId,
  });

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "clientId": clientId,
    };
  }
}
