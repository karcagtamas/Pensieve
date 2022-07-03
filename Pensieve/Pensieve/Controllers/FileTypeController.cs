using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class FileTypeController : ControllerBase
{
    private readonly IFileTypeService fileTypeService;

    public FileTypeController(IFileTypeService fileTypeService)
    {
        this.fileTypeService = fileTypeService;
    }

    [HttpGet]
    public List<FileTypeDTO> GetAll()
    {
        return fileTypeService.GetAllMapped<FileTypeDTO>().ToList();
    }

    [HttpGet("{id:int}")]
    public FileTypeDTO Get(int id)
    {
        return fileTypeService.GetMapped<FileTypeDTO>(id);
    }
}
