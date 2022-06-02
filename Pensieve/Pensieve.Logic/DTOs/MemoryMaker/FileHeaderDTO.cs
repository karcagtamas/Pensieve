namespace Pensieve.Logic.DTOs.MemoryMaker;

public class FileHeaderDTO
{
    public string Id { get; set; } = default!;
    public FileTypeLightDTO FileType { get; set; } = default!;
    public bool IsNarration { get; set; }
    public bool IsMain { get; set; }
    public DateTime Creation { get; set; }
    public string FileStoreId { get; set; } = default!;
}
