namespace Pensieve.Logic.DTOs.MemoryMaker;

public class FileTypeDTO
{
    public int Id { get; set; }
    public string Title { get; set; } = default!;
    public List<ExtensionDTO> Extensions { get; set; } = default!; 
}
