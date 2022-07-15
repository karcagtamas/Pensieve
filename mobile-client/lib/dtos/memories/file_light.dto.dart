class FileLightDTO {
  late String id;
  late String name;
  late String extension;
  late int size;

  FileLightDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    extension = json["extension"];
    size = json["size"];
  }
}
