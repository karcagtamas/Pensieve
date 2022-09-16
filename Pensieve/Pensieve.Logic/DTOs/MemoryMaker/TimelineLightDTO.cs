namespace Pensieve.Logic.DTOs.MemoryMaker;

public class TimelineLightDTO
{
    public int Id { get; set; }
    public DateTime Creation { get; set; }
    public bool Private { get; set; }
    public string Creator { get; set; } = default!;
}
