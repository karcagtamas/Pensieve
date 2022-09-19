using Pensieve.DataAccess.Enums;

namespace Pensieve.Logic.DTOs.MemoryMaker;

public class MemoryDTO
{
    public long Id { get; set; }
    public string Title { get; set; } = default!;
    public MemoryCategoryDTO Category { get; set; } = default!;
    public DateTime DateTime { get; set; }
    public string? Place { get; set; }
    public string? MusicLink { get; set; }
    public string? Tags { get; set; }
    public string? Emotions { get; set; }
    public string? Description { get; set; }
    public MemoryType Type { get; set; }
    public List<FileHeaderDTO> Files { get; set; } = default!;
}
