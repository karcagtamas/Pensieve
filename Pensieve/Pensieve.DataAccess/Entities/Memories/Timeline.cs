using System.ComponentModel.DataAnnotations;
using KarcagS.Common.Attributes;
using KarcagS.Common.Tools.Entities;
using Pensieve.DataAccess.Enums;

namespace Pensieve.DataAccess.Entities.Memories;

public class Timeline : IEntity<int>, ICreationEntity
{
    [Key]
    [Required]
    public int Id { get; set; }

    [Required]
    public string Title { get; set; } = default!;

    [Required]
    public DateTime Creation { get; set; }

    [Required]
    public TimelineCategory Category { get; set; }

    [User(onlyInit: true)]
    public string CreatorId { get; set; } = default!;

    public virtual User Creator { get; set; } = default!;
    public virtual ICollection<Memory> Memories { get; set; } = default!;
    public virtual ICollection<UserTimeline> Users { get; set; } = default!;
}
