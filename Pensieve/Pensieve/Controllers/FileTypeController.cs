using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.DataAccess.Enums;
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
    public List<FileTypeDTO> GetAll([FromQuery] bool available) => fileTypeService.GetMappedList<FileTypeDTO>(x => !available || x.Id == (int)FileTypeId.Image).ToList();

    [HttpGet("{id:int}")]
    public FileTypeDTO Get(int id) => fileTypeService.GetMapped<FileTypeDTO>(id);
}
