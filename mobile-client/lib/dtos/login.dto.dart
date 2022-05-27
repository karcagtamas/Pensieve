class LoginResultDTO {
  String token = "";

  LoginResultDTO.fromJSON(Map<String, dynamic> json) {
    token = json["token"];
  }
}
