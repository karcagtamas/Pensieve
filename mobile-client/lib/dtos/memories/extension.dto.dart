class ExtensionDTO {
  late int id;
  late String mimeType;

  ExtensionDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    mimeType = json["mimeType"];
  }
}
