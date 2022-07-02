import 'package:pensieve/dtos/film/film.dto.dart';
import 'package:pensieve/dtos/film/film_exists_status.dto.dart';
import 'package:pensieve/dtos/film/film_status.dto.dart';
import 'package:pensieve/repositories/abstract_repository.dart';

class FilmRepository extends AbstractRepository {
  final String segment = "Film";

  FilmRepository(RepositorySettings settings) : super(settings);

  Future<FilmExistStatusDTO?> exists() {
    return get("$segment/Exists", FilmExistStatusDTO.fromJSON);
  }

  Future<FilmDTO?> getFilm() {
    return get(segment, FilmDTO.fromJSON);
  }

  Future<void> generate() {
    return postWithoutBody("$segment/Generate");
  }

  Future<FilmStatusDTO> getFilmStatus() {
    return get("$segment/Status", FilmStatusDTO.fromJSON);
  }

  String getVideoContentUrl() {
    return "$baseApiHref/$segment/Content";
  }
}
