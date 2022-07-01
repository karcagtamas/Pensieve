using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities.Film;

namespace Pensieve.Logic.Services.Film.Interfaces;

public interface IFilmService : IMapperRepository<UserFilm, long>
{
    Task ApplyFilm();
}
