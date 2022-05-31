using AutoMapper;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using Microsoft.EntityFrameworkCore;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class MemoryService : MapperRepository<Memory, long, string>, IMemoryService
{
    private readonly IFileService fileService;

    public MemoryService(DatabaseContext context, ILoggerService loggerService, IUtilsService<string> utilsService, IMapper mapper, IFileService fileService) : base(context, loggerService, utilsService, mapper, "Memory")
    {
        this.fileService = fileService;
    }
}
