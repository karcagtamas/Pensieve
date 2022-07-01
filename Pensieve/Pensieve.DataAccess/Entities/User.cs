using KarcagS.Common.Tools.Entities;
using Microsoft.AspNetCore.Identity;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.DataAccess.Entities.Film;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities;

public class User : IdentityUser<string>, IEntity<string>
{
    [Required]
    public DateTime Registration { get; set; }

    [Required]
    public DateTime LastLogin { get; set; }

    [Required]
    [MaxLength(100)]
    public string? FullName { get; set; }

    [Required]
    public DateTime BirthDay { get; set; }

    [Required]
    public bool Disabled { get; set; }

    public string? ImageTitle { get; set; }

    public byte[]? ImageData { get; set; }

    public string? ParentId { get; set; }

    [Required]
    public bool HasActualFilm { get; set; }

    public virtual User? Parent { get; set; }
    public virtual ICollection<FileContent> CreatedFiles { get; set; } = default!;
    public virtual ICollection<UserSubscription> Subscriptions { get; set; } = default!;
    public virtual ICollection<MemoryShareFlow> SentMemories { get; set; } = default!;
    public virtual ICollection<MemoryShareFlow> ReceivedMemories { get; set; } = default!;
    public virtual ICollection<MemoryPerson> ConnectedMemories { get; set; } = default!;
    public virtual ICollection<User> Children { get; set; } = default!;
    public virtual ICollection<RefreshToken> RefreshTokens { get; set; } = default!;
    public virtual ICollection<Memory> Memories { get; set; } = default!;
    public virtual UserFilm Film { get; set; } = default!;

}
