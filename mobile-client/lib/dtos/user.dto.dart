import 'package:pensieve/dtos/role.dto.dart';

class UserDTO {
  late int id;
  late String userName;
  late RoleDTO role;

  UserDTO() {
    id = 0;
    userName = "";
    role = RoleDTO();
  }

  UserDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    userName = json["userName"];
    role = RoleDTO.fromJSON(json["role"]);
  }
}
