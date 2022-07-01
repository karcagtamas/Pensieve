using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class FilmController
{
    private readonly IFilmService filmService;

    public FilmController(IFilmService filmService)
    {
        this.filmService = filmService;
    }

    [HttpPost("Generate")]
    public async Task Generate()
    {
        await filmService.ApplyFilm();
    }
}
