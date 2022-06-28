using AutoMapper;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Mappers.MemoryMaker;

public class MemoryMapper : Profile
{
    public MemoryMapper()
    {
        CreateMap<MemoryModel, Memory>()
            .ForMember(dest => dest.Files, opt => opt.Ignore());
        CreateMap<Memory, MemoryListDTO>()
            .ForMember(dest => dest.File, opt => opt.Ignore());
        CreateMap<Memory, MemoryDTO>()
            .ForMember(dest => dest.Files, opt => opt.MapFrom(src => src.Files.OrderByDescending(x => x.IsMain).ThenBy(x => x.File.Creation).ToList()));
        CreateMap<MemoryFile, FileHeaderDTO>()
            .ForMember(dest => dest.Id, opt => opt.MapFrom(src => src.FileId))
            .ForMember(dest => dest.FileType, opt => opt.MapFrom(src => src.File.Type))
            .ForMember(dest => dest.Creation, opt => opt.MapFrom(src => src.File.Creation))
            .ForMember(dest => dest.FileStoreId, opt => opt.MapFrom(src => src.File.FileStoreId));

        CreateMap<MemoryCategory, MemoryCategoryDTO>();

        CreateMap<FileModel, FileDataAccess.Entities.File>();
        CreateMap<FileDataAccess.Entities.File, FileDTO>();
        CreateMap<FileDataAccess.Entities.File, FileLightDTO>();

        CreateMap<FileType, FileTypeDTO>();
        CreateMap<FileType, FileTypeLightDTO>();
        CreateMap<EnabledExtension, ExtensionDTO>();
    }
}
