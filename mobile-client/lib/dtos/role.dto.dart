class RoleDTO {
  late int id;
  late String name;

  RoleDTO() {
    id = 0;
    name = "";
  }

  RoleDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
  }
}
