namespace Pensieve.Logic.DTOs.MemoryMaker;

public class TimelineLightDTO
{
    public int Id { get; set; }
    public string Title { get; set; } = default!;
    public DateTime Creation { get; set; }
    public bool Private { get; set; }
    public string Creator { get; set; } = default!;
}
