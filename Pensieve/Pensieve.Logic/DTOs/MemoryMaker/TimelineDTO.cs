namespace Pensieve.Logic.DTOs.MemoryMaker;

public class TimelineDTO : TimelineLightDTO
{
    public List<MemoryListDTO> Memories { get; set; } = default!;
}
