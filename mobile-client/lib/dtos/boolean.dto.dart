class BooleanDTO {
  late bool value;

  BooleanDTO.fromJSON(Map<String, dynamic> json) {
    value = json["value"];
  }
}
