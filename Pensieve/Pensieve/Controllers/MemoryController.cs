using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class MemoryController
{
    private readonly IMemoryService memoryService;

    public MemoryController(IMemoryService memoryService)
    {
        this.memoryService = memoryService;
    }

    [HttpGet]
    public List<MemoryDTO> GetAll()
    {
        return memoryService.GetAllMapped<MemoryDTO>().ToList();
    }

    [HttpGet("{id:long}")]
    public MemoryDTO GetAll(long id)
    {
        return memoryService.GetMapped<MemoryDTO>(id);
    }

    [HttpPost]
    public void Create([FromBody] MemoryModel model)
    {
        memoryService.CreateFromModel(model);
    }
}
