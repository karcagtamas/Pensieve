using Pensieve.DataAccess.Enums;

namespace Pensieve.Logic.DTOs.MemoryMaker;

public class MemoryListDTO
{
    public long Id { get; set; }
    public string Title { get; set; } = default!;
    public MemoryCategoryDTO Category { get; set; } = default!;
    public DateTime DateTime { get; set; }
    public FileLightDTO? File { get; set; } = default!;
    public MemoryType Type { get; set; }
}
