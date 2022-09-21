using AutoMapper;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Mappers.MemoryMaker;

public class TimelineMapper : Profile
{
    public TimelineMapper()
    {
        CreateMap<Timeline, TimelineLightDTO>()
            .ForMember(dest => dest.Creator, opt => opt.MapFrom(src => src.Creator.UserName));
        CreateMap<Timeline, TimelineDTO>()
            .ForMember(dest => dest.Creator, opt => opt.MapFrom(src => src.Creator.UserName))
            .ForMember(dest => dest.Memories, opt => opt.Ignore());

        CreateMap<TimelineModel, Timeline>();
    }
}
