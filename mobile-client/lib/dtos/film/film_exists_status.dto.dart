class FilmExistStatusDTO {
  late bool exists;

  FilmExistStatusDTO() {
    exists = false;
  }

  FilmExistStatusDTO.fromJSON(Map<String, dynamic> json) {
    exists = json["exists"];
  }
}
