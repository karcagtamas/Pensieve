using Pensieve.DataAccess.Entities.MemoryMaker;

namespace Pensieve.Logic.DTOs.MemoryMaker;

public class FileDTO
{
    public FileHeaderDTO Header { get; set; } = default!;
    public string Id { get; set; } = default!;
    public string Name { get; set; } = default!;
    public string Extension { get; set; } = default!;
    public int Size { get; set; }
    public byte[] Content { get; set; } = default!;

    public FileDTO(FileDataAccess.Entities.File file, FileHeaderDTO header)
    {
        Header = header;
        Id = file.Id;
        Name = file.Name;
        Extension = file.Extension;
        Size = file.Size;
        Content = file.Content;
    }
}
