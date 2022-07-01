namespace Pensieve.Logic.DTOs.MemoryMaker;

public class FileDTO
{
    public FileHeaderDTO Header { get; set; } = default!;
    public string Id { get; set; } = default!;
    public string Name { get; set; } = default!;
    public string Extension { get; set; } = default!;
    public string MimeType { get; set; } = default!;
    public long Size { get; set; }
    public byte[] Content { get; set; } = default!;

    public FileDTO(FileDataAccess.Entities.File file, FileHeaderDTO header)
    {
        Header = header;
        Id = file.Id;
        Name = file.Name;
        Extension = file.Extension;
        MimeType = file.MimeType;
        Size = file.Size;
        Content = file.Content;
    }
}
