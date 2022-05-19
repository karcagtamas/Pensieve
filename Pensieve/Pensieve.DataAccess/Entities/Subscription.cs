using KarcagS.Common.Tools.Entities;
using Pensieve.DataAccess.Entities.MemoryMaker;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities;

public class Subscription : IEntity<long>
{
    [Key]
    public long Id { get; set; }

    [Required]
    public int MaxMemoryFileContent { get; set; }

    [Required]
    public decimal Cost { get; set; }

    [Required]
    public string Name { get; set; } = default!;

    [Required]
    public bool IsFree { get; set; }

    public virtual ICollection<UserSubscription> Users { get; set; } = default!;
    public virtual ICollection<FileTypeSettings> FileTypeSettings { get; set; } = default!;
}
