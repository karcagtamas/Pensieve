class MemoryDecadeDTO {
  late int number;
  late String title;

  MemoryDecadeDTO.fromJSON(Map<String, dynamic> json) {
    number = json["number"];
    title = json["title"];
  }
}
