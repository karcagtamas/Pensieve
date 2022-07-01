namespace Pensieve.Logic.DTOs.Film;

public class FilmDTO
{
    public FilmHeaderDTO Header { get; set; }
    public string Id { get; set; }
    public string Name { get; set; }
    public string Extension { get; set; }
    public string MimeType { get; set; }
    public long Size { get; set; }
    public byte[] Content { get; set; }

    public FilmDTO(FileDataAccess.Entities.File file, FilmHeaderDTO header)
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
