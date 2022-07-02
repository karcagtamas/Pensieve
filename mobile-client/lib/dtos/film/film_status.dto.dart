class FilmStatusDTO {
  late bool isActual;
  late bool exists;
  late bool generateAvailable;
  late bool needGenerate;

  FilmStatusDTO.fromJSON(Map<String, dynamic> json) {
    isActual = json["isActual"];
    exists = json["exists"];
    generateAvailable = json["generateAvailable"];
    needGenerate = json["needGenerate"];
  }
}
