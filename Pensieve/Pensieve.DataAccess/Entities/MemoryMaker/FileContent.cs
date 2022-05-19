using KarcagS.Common.Attributes;
using KarcagS.Common.Tools.Entities;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class FileContent : IEntity<string>
{
    [Key]
    public string Id { get; set; } = default!;

    [Required]
    public string FileName { get; set; } = default!;

    [Required]
    public int FileSize { get; set; }

    [Required]
    [User(onlyInit: true)]
    public string CreatorId { get; set; } = default!;

    [Required]
    public int TypeId { get; set; }

    [Required]
    public DateTime Creation { get; set; }

    public virtual User Creator { get; set; } = default!;
    public virtual FileType Type { get; set; } = default!;
    public virtual ICollection<MemoryFile> Memories { get; set; } = default!;
}
