using System.ComponentModel.DataAnnotations;

namespace Pensieve.Logic.Models.MemoryMaker;

public class MemoryModel
{
    [Required]
    [MaxLength(40)]
    public string Title { get; set; } = default!;

    [Required]
    public int CategoryId { get; set; }

    [Required]
    public FileModel File { get; set; } = default!;

    public DateTime? DateTime { get; set; }

    public string? Place { get; set; }
    public string? MusicLink { get; set; }
    public string? Tags { get; set; }
    public string? Emotions { get; set; }

    [MaxLength(400)]
    public string? Description { get; set; }
}
