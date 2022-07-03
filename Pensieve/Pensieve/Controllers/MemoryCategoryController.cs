using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class MemoryCategoryController : ControllerBase
{
    private readonly IMemoryCategoryService memoryCategoryService;

    public MemoryCategoryController(IMemoryCategoryService memoryCategoryService)
    {
        this.memoryCategoryService = memoryCategoryService;
    }

    [HttpGet]
    public List<MemoryCategoryDTO> GetAll()
    {
        return memoryCategoryService.GetAllMapped<MemoryCategoryDTO>()
            .OrderBy(x => x.Order)
            .ToList();
    }

    [HttpGet("{id:int}")]
    public MemoryCategoryDTO Get(int id)
    {
        return memoryCategoryService.GetMapped<MemoryCategoryDTO>(id);
    }
}
