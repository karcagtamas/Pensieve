using AutoMapper;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class MemoryCategoryService : MapperRepository<MemoryCategory, int, string>, IMemoryCategoryService
{
    public MemoryCategoryService(DatabaseContext context, ILoggerService loggerService, IUtilsService<string> utilsService, IMapper mapper) : base(context, loggerService, utilsService, mapper, "Memory Category")
    {

    }
}
