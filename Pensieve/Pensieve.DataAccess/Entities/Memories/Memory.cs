using System.ComponentModel.DataAnnotations;
using KarcagS.Common.Attributes;
using KarcagS.Common.Tools.Entities;
using Pensieve.DataAccess.Enums;

namespace Pensieve.DataAccess.Entities.Memories;

public class Memory : IEntity<long>
{
    [Key]
    public long Id { get; set; }

    [Required]
    [MaxLength(40)]
    public string Title { get; set; } = default!;

    [Required]
    [User(onlyInit: true)]
    public string CreatorId { get; set; } = default!;

    [Required]
    public int CategoryId { get; set; }

    [Required]
    public DateTime DateTime { get; set; }

    [Required]
    public int TimelineId { get; set; }

    public string? Place { get; set; }
    public string? MusicLink { get; set; }
    public string? Tags { get; set; }
    public string? Emotions { get; set; }

    [MaxLength(400)]
    public string? Description { get; set; }

    public int? FilmOrder { get; set; }
    public MemoryType Type { get; set; } = MemoryType.Other;

    public virtual User Creator { get; set; } = default!;
    public virtual MemoryCategory Category { get; set; } = default!;
    public virtual Timeline Timeline { get; set; } = default!;
    public virtual ICollection<MemoryFile> Files { get; set; } = default!;
}
