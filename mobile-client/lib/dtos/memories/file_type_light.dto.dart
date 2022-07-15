class FileTypeLightDTO {
  late int id;
  late String title;

  FileTypeLightDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
  }
}
