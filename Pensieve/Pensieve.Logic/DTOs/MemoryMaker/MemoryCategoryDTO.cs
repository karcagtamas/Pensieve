namespace Pensieve.Logic.DTOs.MemoryMaker;

public class MemoryCategoryDTO
{
    public int Id { get; set; }
    public string Name { get; set; } = default!;
    public int Order { get; set; }

    public override bool Equals(object? obj)
    {
        if (obj is null)
        {
            return false;
        }

        if (obj is MemoryCategoryDTO cat)
        {
            return cat.Id == Id;
        }

        return false;
    }

    public override int GetHashCode()
    {
        return base.GetHashCode();
    }
}
