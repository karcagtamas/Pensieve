class MemoryCategoryDTO {
  late int id;
  late String name;
  late int order;

  MemoryCategoryDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    order = json["order"];
  }
}
