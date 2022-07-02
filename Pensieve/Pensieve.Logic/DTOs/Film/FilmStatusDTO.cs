namespace Pensieve.Logic.DTOs.Film;

public class FilmStatusDTO
{
    public bool Exists { get; set; }
    public bool IsActual { get; set; }
    public bool NeedGenerate { get; set; }
    public bool GenerateAvailable { get; set; }
}
