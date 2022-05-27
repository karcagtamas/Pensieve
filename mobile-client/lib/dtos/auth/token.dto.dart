class TokenDTO {
  String accessToken = "";
  String refreshToken = "";
  String userId = "";
  String clientId = "";

  TokenDTO.fromJSON(Map<String, dynamic> json) {
    accessToken = json["accessToken"];
    refreshToken = json["refreshToken"];
    userId = json["userId"];
    clientId = json["clientId"];
  }
}
