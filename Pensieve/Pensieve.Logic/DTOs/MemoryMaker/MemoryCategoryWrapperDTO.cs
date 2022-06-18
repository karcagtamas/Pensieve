namespace Pensieve.Logic.DTOs.MemoryMaker;

public class MemoryCategoryWrapperDTO
{
    public MemoryCategoryDTO Category { get; set; } = default!;
    public List<MemoryListDTO> Memories { get; set; } = default!;
}
