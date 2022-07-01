using AutoMapper;
using Pensieve.DataAccess.Entities.Film;
using Pensieve.Logic.DTOs.Film;

namespace Pensieve.Logic.Mappers.Film;

public class FilmMapper : Profile
{
    public FilmMapper()
    {
        CreateMap<UserFilm, FilmHeaderDTO>()
            .ForMember(dest => dest.Creation, opt => opt.MapFrom(src => src.Creation))
            .ForMember(dest => dest.FileStoreId, opt => opt.MapFrom(src => src.FileStoreId));
    }
}
