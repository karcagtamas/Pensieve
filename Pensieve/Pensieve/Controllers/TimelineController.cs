using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class TimelineController : ControllerBase
{
    private readonly ITimelineService timelineService;

    public TimelineController(ITimelineService timelineService)
    {
        this.timelineService = timelineService;

    }

    [HttpGet("{id}")]
    public TimelineDTO Get(int id) => timelineService.GetMapped<TimelineDTO>(id);

    [HttpGet]
    public List<TimelineLightDTO> GetList() => timelineService.GetByUser();
}
