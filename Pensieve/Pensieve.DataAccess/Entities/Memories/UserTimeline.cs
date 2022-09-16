using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.Memories;

public class UserTimeline
{
    [Required]
    public int TimelineId { get; set; }

    [Required]
    public string UserId { get; set; } = default!;

    public virtual Timeline Timeline { get; set; } = default!;
    public virtual User User { get; set; } = default!;
}
