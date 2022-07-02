class UserActualFilmStatusDTO {
  late bool hasActualFilm;

  UserActualFilmStatusDTO() {
    hasActualFilm = false;
  }

  UserActualFilmStatusDTO.fromJSON(Map<String, dynamic> json) {
    hasActualFilm = json["hasActualFilm"];
  }
}
