using Pensieve.DataAccess.Enums;

namespace Pensieve.Logic.Models.MemoryMaker;

public class TimelineModel
{
    public TimelineCategory Category { get; set; }
    public string Title { get; set; } = default!;
}
