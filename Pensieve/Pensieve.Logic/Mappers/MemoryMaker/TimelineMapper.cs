using AutoMapper;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.Logic.DTOs.MemoryMaker;

namespace Pensieve.Logic.Mappers.MemoryMaker;

public class TimelineMapper : Profile
{
    public TimelineMapper()
    {
        CreateMap<Timeline, TimelineLightDTO>()
            .ForMember(dest => dest.Creator, opt => opt.MapFrom(src => src.Creator.UserName));
        CreateMap<Timeline, TimelineDTO>()
            .ForMember(dest => dest.Creator, opt => opt.MapFrom(src => src.Creator.UserName))
            .ForMember(dest => dest.Memories, opt => opt.MapFrom(src => src.Memories));
    }
}
