using AutoMapper;
using KarcagS.Common.Helpers;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using Microsoft.EntityFrameworkCore;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.DataAccess.Enums;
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

        memoryService.CreateWithFiles(model);
    }

    public void CreateByCategory(TimelineModel model)
    {
        if (model.Category == TimelineCategory.Private)
        {

            ExceptionHelper.Throw(HasPrivate(), "Cannot create more private timelines.");

            CreateInitialUserTimeline(Utils.GetCurrentUser<User>(), model.Title);
        }
    }

    public void CreateInitialUserTimeline(User user, string title = "My")
    {
        // Create timeline
        var initialTimeline = new Timeline
        {
            Category = TimelineCategory.Private,
            CreatorId = user.Id,
            Creation = DateTime.Now,
            Title = title,
        };
        Context.Set<Timeline>().Add(initialTimeline);
        Context.SaveChanges();

        // Add timeline access right
        AddInitialTimelineAccess(user.Id, initialTimeline.Id);

        // Add first memory
        AddDefaultBirthMemory(user, initialTimeline.Id);
    }

    public List<TimelineLightDTO> GetByUser()
    {
        var userId = Utils.GetRequiredCurrentUserId();

        return Mapper.Map<List<TimelineLightDTO>>(GetListAsQuery(x => x.Users.Any(u => u.UserId == userId))
            .OrderBy(x => x.Category)
            .Include(x => x.Users)
            .Include(x => x.Creator)
            .Include(x => x.Memories)
            .ToList());
    }

    public TimelineDTO GetWithFiles(int id)
    {
        var timeline = Get(id);
        var dto = Mapper.Map<TimelineDTO>(timeline);

        dto.Memories = memoryService.ExtractMemoryList(timeline.Memories).OrderByDescending(x => x.DateTime).ToList();

        return dto;
    }

    public bool HasPrivate()
    {
        var userId = Utils.GetRequiredCurrentUserId();

        return Count(x => x.Category == TimelineCategory.Private && x.Users.Select(x => x.UserId).Any(x => x == userId)) > 0;
    }

    private void AddInitialTimelineAccess(string userId, int timelineId)
    {
        // Add timeline access right
        var userTimeline = new UserTimeline
        {
            UserId = userId,
            TimelineId = timelineId
        };
        Context.Set<UserTimeline>().Add(userTimeline);
        Context.SaveChanges();
    }

    private void AddDefaultBirthMemory(User user, int timelineId)
    {
        var memory = new Memory
        {
            Title = "Birth",
            CreatorId = user.Id,
            CategoryId = 1,
            DateTime = user.BirthDay,
            TimelineId = timelineId,
            Type = MemoryType.UserInitial,
        };
        Context.Set<Memory>().Add(memory);
        Context.SaveChanges();
    }
}
