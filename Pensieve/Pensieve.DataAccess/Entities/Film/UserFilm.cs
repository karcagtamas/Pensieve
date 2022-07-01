using KarcagS.Common.Attributes;
using KarcagS.Common.Tools.Entities;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities.Film;

public class UserFilm : IEntity<long>, ICreationEntity
{
    [Key]
    public long Id { get; set; }

    [Required]
    public DateTime Creation { get; set; }

    [Required]
    public string FileStoreId { get; set; } = default!;

    [Required]
    [User(onlyInit: true)]
    public string UserId { get; set; } = default!;

    public virtual User User { get; set; } = default!;
}
