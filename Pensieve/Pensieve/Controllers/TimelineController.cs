using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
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
    public TimelineDTO Get(int id) => timelineService.GetWithFiles(id);

    [HttpGet]
    public List<TimelineLightDTO> GetList() => timelineService.GetByUser();

    [HttpGet("Private")]
    public BooleanDTO HasPrivate() => new BooleanDTO { Value = timelineService.HasPrivate() };

    [HttpPost]
    public void Create([FromBody] TimelineModel model) => timelineService.CreateByCategory(model);
}
