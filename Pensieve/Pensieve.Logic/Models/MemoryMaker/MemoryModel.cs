using System.ComponentModel.DataAnnotations;

namespace Pensieve.Logic.Models.MemoryMaker;

public class MemoryModel
{
    [Required]
    public int TimelineId { get; set; }

    [Required]
    [MaxLength(40)]
    public string Title { get; set; } = default!;

    [Required]
    public int CategoryId { get; set; }

    [Required]
    public List<FileModel> Files { get; set; } = default!;

    [Required]
    public DateTime DateTime { get; set; }

    public FileModel? Narration { get; set; }
    public string? Place { get; set; }
    public string? MusicLink { get; set; }
    public string? Tags { get; set; }
    public string? Emotions { get; set; }

    [MaxLength(400)]
    public string? Description { get; set; }

    [Required]
    public bool SaveToFilm { get; set; }

    public int? FilmOrder { get; set; }
}
