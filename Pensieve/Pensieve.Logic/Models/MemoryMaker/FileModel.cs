using System.ComponentModel.DataAnnotations;

namespace Pensieve.Logic.Models.MemoryMaker;

public class FileModel
{
    [Required]
    public string Name { get; set; } = default!;

    [Required]
    public string Extension { get; set; } = default!;

    [Required]
    public string MimeType { get; set; } = default!;

    [Required]
    public long Size { get; set; } = default!;

    [Required]
    public int TypeId { get; set; }

    [Required]
    public byte[] Content { get; set; } = default!;
}
