namespace Pensieve.Logic.DTOs.MemoryMaker;

public class MemoryWrapperDTO
{
    public MemoryCategoryDTO Category { get; set; } = default!;
    public List<MemoryListDTO> Memories { get; set; } = default!;
}
