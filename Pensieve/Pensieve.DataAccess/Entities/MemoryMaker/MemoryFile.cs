using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class MemoryFile
{
    [Required]
    public long MemoryId { get; set; }

    [Required]
    public string FileId { get; set; } = default!;

    [Required]
    public bool IsNarration { get; set; }

    [Required]
    public bool IsMain { get; set; }

    public virtual Memory Memory { get; set; } = default!;
    public virtual FileContent File { get; set; } = default!;

}
