using KarcagS.Common.Tools.Entities;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class MemoryCategory : IEntity<int>
{
    [Key]
    public int Id { get; set; }

    [Required]
    [MaxLength(30)]
    public string Name { get; set; } = default!;

    [Required]
    public int Order { get; set; }

    public virtual ICollection<Memory> Memories { get; set; } = default!;

    public override bool Equals(object? obj)
    {
        if (obj is null)
        {
            return false;
        }
        
        if (obj is MemoryCategory cat)
        {
            return cat.Id == Id;
        }

        return false;
    }

    public override int GetHashCode()
    {
        return base.GetHashCode();
    }
}
