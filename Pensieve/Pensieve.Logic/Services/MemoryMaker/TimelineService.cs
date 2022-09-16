using AutoMapper;
using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using Microsoft.EntityFrameworkCore;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class TimelineService : MapperRepository<Timeline, int, string>, ITimelineService
{
    private readonly IMemoryService memoryService;

    public TimelineService(DatabaseContext context, ILoggerService loggerService, IUtilsService<string> utilsService, IMapper mapper, IMemoryService memoryService) : base(context, loggerService, utilsService, mapper, "Timeline")
    {
        this.memoryService = memoryService;
    }

    public void AddMemory(MemoryModel model)
    {
        var timeline = Get(model.TimelineId);

        if (timeline.Private && timeline.Memories.Count() > 1)
        {
            throw new ServerException("Timeline is private. Can't add new memory to it.");
        }

        memoryService.CreateWithFiles(model);
    }

    public List<TimelineLightDTO> GetByUser()
    {
        var userId = Utils.GetRequiredCurrentUserId();

        return Mapper.Map<List<TimelineLightDTO>>(GetListAsQuery(x => x.Users.Any(u => u.UserId == userId))
            .Include(x => x.Users)
            .Include(x => x.Creator)
            .Include(x => x.Memories)
            .ToList());
    }
}
