using AutoMapper;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Mappers.MemoryMaker;

public class MemoryMapper : Profile
{
    public MemoryMapper()
    {
        CreateMap<MemoryModel, Memory>();
        CreateMap<Memory, MemoryDTO>()
            .ForMember(dest => dest.Files, opt => opt.Ignore());

        CreateMap<MemoryCategory, MemoryCategoryDTO>();

        CreateMap<FileModel, FileDataAccess.Entities.File>();
    }
}
