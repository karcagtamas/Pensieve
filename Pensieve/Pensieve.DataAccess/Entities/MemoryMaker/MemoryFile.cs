using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class MemoryFile
{
    [Key]
    public long MemoryId { get; set; }

    [Key]
    public string FileId { get; set; } = default!;

    [Required]
    public bool IsNarration { get; set; }

    public virtual Memory Memory { get; set; } = default!;
    public virtual FileContent File { get; set; } = default!;

}
