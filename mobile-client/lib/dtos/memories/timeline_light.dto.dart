class TimelineLightDTO {
  late int id;
  late String title;
  late DateTime creation;
  late bool private;
  late String creator;

  TimelineLightDTO.fromJSON(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    creation = DateTime.parse(json["creation"]);
    creator = json["creator"];
    private = json["private"];
  }
}
