namespace Pensieve.Logic.DTOs.MemoryMaker;

public class MemoryDecadeWrapperDTO
{
    public MemoryDecadeDTO Decade { get; set; } = default!;
    public List<MemoryListDTO> Memories { get; set; } = default!;
}
