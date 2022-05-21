using KarcagS.Common.Tools.Entities;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class FileTypeSettings : IEntity<int>
{
    [Key]
    public int Id { get; set; }

    [Required]
    public string Key { get; set; } = default!;

    [Required]
    public string Value { get; set; } = default!;

    [Required]
    public int FileTypeId { get; set; }

    [Required]
    public long SubscriptionId { get; set; }

    public virtual FileType FileType { get; set; } = default!;
    public virtual Subscription Subscription { get; set; } = default!;
}
