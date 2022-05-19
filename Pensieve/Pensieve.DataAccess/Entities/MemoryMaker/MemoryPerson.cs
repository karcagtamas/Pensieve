using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class MemoryPerson
{
    [Key]
    public long MemoryId { get; set; }

    [Key]
    public string UserId { get; set; } = default!;

    public virtual Memory Memory { get; set; } = default!;
    public virtual User User { get; set; } = default!;
}
