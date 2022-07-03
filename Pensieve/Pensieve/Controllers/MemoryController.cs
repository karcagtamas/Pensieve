using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class MemoryController : ControllerBase
{
    private readonly IMemoryService memoryService;

    public MemoryController(IMemoryService memoryService)
    {
        this.memoryService = memoryService;
    }

    [HttpGet("Category")]
    public List<MemoryCategoryWrapperDTO> GetCategoryList([FromQuery] string? searchText) => memoryService.GetCategoryList(searchText);

    [HttpGet("Decade")]
    public List<MemoryDecadeWrapperDTO> GetDecadeList([FromQuery] string? searchText) => memoryService.GetDecadeList(searchText);

    [HttpGet("{id:long}")]
    public MemoryDTO Get(long id) => memoryService.GetMapped<MemoryDTO>(id);

    [HttpPost]
    public void Create([FromBody] MemoryModel model) => memoryService.CreateWithFiles(model);

    [HttpGet("{id:long}/File")]
    public List<FileDTO> GetFiles(long id) => memoryService.GetFiles(id);

    [HttpGet("{id:long}/File/{content}")]
    public FileDTO GetFile(long id, string content) => memoryService.GetFile(id, content);

    [HttpGet("Mongo/File/{id}")]
    public FileDTO GetFile(string id) => memoryService.GetFile(id);

    [HttpGet("Mongo/File/{id}/Content")]
    public IActionResult GetFileContent(string id)
    {
        var file = memoryService.GetFile(id);
        return new FileContentResult(file.Content, file.MimeType);
    }

    [HttpDelete("{id}")]
    public void Delete(int id) => memoryService.DeleteById(id);
}
