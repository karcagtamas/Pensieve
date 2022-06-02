using AutoMapper;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class FileTypeService : MapperRepository<FileType, int, string>, IFileTypeService
{
    public FileTypeService(DatabaseContext context, ILoggerService loggerService, IUtilsService<string> utilsService, IMapper mapper) : base(context, loggerService, utilsService, mapper, "File Type")
    {
    }
}
