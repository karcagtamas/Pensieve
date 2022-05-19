using KarcagS.Common.Tools.Entities;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class FileType : IEntity<int>
{
    [Key]
    public int Id { get; set; }

    [Required]
    public string Title { get; set; } = default!;

    public virtual ICollection<EnabledExtension> Extensions { get; set; } = default!;
    public virtual ICollection<FileContent> Files { get; set; } = default!;
    public virtual ICollection<FileTypeSettings> Settings { get; set; } = default!;
}
