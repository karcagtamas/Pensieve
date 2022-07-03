using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities.Film;
using Pensieve.Logic.DTOs.Film;

namespace Pensieve.Logic.Services.Film.Interfaces;

public interface IFilmService : IMapperRepository<UserFilm, long>
{
    FilmStatusDTO GetFilmStatus();
    Task ApplyFilm();
    bool Exists();
    FilmDTO GetUserFilm();
    FilmDTO GetFilm(string id);
}
