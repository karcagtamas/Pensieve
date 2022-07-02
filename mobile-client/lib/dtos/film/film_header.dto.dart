class FilmHeaderDTO {
  late DateTime creation;
  late String fileStoreId;

  FilmHeaderDTO.fromJSON(Map<String, dynamic> json) {
    creation = DateTime.parse(json["creation"]);
    fileStoreId = json["fileStoreId"];
  }
}
