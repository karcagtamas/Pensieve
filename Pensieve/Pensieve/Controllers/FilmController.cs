using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs.Film;
using Pensieve.Logic.Services.Film.Interfaces;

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
    public async Task Generate() => await filmService.ApplyFilm();

    [HttpGet("Exists")]
    public bool Exists() => filmService.Exists();

    [HttpGet]
    public FilmDTO Get() => filmService.GetUserFilm();

    [HttpGet("Content")]
    public IActionResult GetContent()
    {
        var file = filmService.GetUserFilm();
        return new FileContentResult(file.Content, file.MimeType);
    }
}
