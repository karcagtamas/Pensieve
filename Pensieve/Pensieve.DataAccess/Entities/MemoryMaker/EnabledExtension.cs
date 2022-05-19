using KarcagS.Common.Tools.Entities;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class EnabledExtension : IEntity<int>
{
    [Key]
    public int Id { get; set; }

    [Required]
    public string MimeType { get; set; } = default!;

    [Required]
    public int FileTypeId { get; set; }

    public virtual FileType FileType { get; set; } = default!;
}
