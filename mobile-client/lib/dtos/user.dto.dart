class UserDTO {
  late String id;
  late String userName;
  late String email;
  late String fullName;
  late DateTime birthday;

  UserDTO() {
    id = "";
    userName = "";
    email = "";
    fullName = "";
  }

  UserDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    userName = json["userName"];
    email = json["email"];
    fullName = json["fullName"];
    birthday = DateTime.parse(json["birthDay"]);
  }
}
