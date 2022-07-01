using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.Film;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.DataAccess.Enums;

namespace Pensieve.DataAccess;

public class DatabaseContext : IdentityDbContext<User, Role, string>
{
    public DbSet<UserSubscription> UserSubscriptions { get; set; } = default!;
    public DbSet<Subscription> Subscriptions { get; set; } = default!;
    public DbSet<RefreshToken> RefreshTokens { get; set; } = default!;


    public DbSet<Memory> Memories { get; set; } = default!;
    public DbSet<MemoryCategory> MemoryCategories { get; set; } = default!;
    public DbSet<MemoryFile> MemoryFiles { get; set; } = default!;
    public DbSet<MemoryPerson> MemoryPeople { get; set; } = default!;
    public DbSet<MemoryShareFlow> MemoryShareFlows { get; set; } = default!;
    public DbSet<FileContent> Files { get; set; } = default!;
    public DbSet<FileType> FileTypes { get; set; } = default!;
    public DbSet<EnabledExtension> EnabledExtensions { get; set; } = default!;

    public DbSet<UserFilm> Films { get; set; } = default!;


    public DatabaseContext(DbContextOptions<DatabaseContext> options) : base(options)
    {
    }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // User
        modelBuilder.Entity<User>()
            .HasIndex(user => user.UserName)
            .IsUnique();
        modelBuilder.Entity<User>()
            .HasIndex(user => user.Email)
            .IsUnique();
        modelBuilder.Entity<User>()
            .HasOne(x => x.Parent)
            .WithMany(x => x.Children)
            .OnDelete(DeleteBehavior.ClientCascade);

        // Refresh token
        modelBuilder.Entity<RefreshToken>()
            .HasIndex(t => t.Token)
            .IsUnique();
        modelBuilder.Entity<RefreshToken>()
            .HasOne(x => x.User)
            .WithMany(x => x.RefreshTokens)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);

        // Subscriptions
        modelBuilder.Entity<UserSubscription>()
            .HasKey(x => new { x.UserId, x.SubscriptionId });
        modelBuilder.Entity<UserSubscription>()
            .HasOne(x => x.Subscription)
            .WithMany(x => x.Users)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
        modelBuilder.Entity<UserSubscription>()
            .HasOne(x => x.User)
            .WithMany(x => x.Subscriptions)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);

        // Memories
        modelBuilder.Entity<Memory>()
            .HasOne(x => x.Owner)
            .WithMany(x => x.Memories)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
        modelBuilder.Entity<Memory>()
            .HasOne(x => x.Category)
            .WithMany(x => x.Memories)
            .IsRequired()
            .OnDelete(DeleteBehavior.Restrict);
        modelBuilder.Entity<MemoryPerson>()
            .HasKey(x => new { x.UserId, x.MemoryId });
        modelBuilder.Entity<MemoryPerson>()
            .HasOne(x => x.User)
            .WithMany(x => x.ConnectedMemories)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
        modelBuilder.Entity<MemoryPerson>()
            .HasOne(x => x.Memory)
            .WithMany(x => x.People)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
        modelBuilder.Entity<MemoryFile>()
            .HasKey(x => new { x.FileId, x.MemoryId });
        modelBuilder.Entity<MemoryFile>()
            .HasOne(x => x.Memory)
            .WithMany(x => x.Files)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
        modelBuilder.Entity<MemoryFile>()
            .HasOne(x => x.File)
            .WithMany(x => x.Memories)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
        modelBuilder.Entity<MemoryShareFlow>()
            .HasOne(x => x.Sender)
            .WithMany(x => x.SentMemories)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
        modelBuilder.Entity<MemoryShareFlow>()
            .HasOne(x => x.Receiver)
            .WithMany(x => x.ReceivedMemories)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);

        // Files
        modelBuilder.Entity<FileContent>()
            .HasOne(x => x.Creator)
            .WithMany(x => x.CreatedFiles)
            .IsRequired()
            .OnDelete(DeleteBehavior.Restrict);
        modelBuilder.Entity<FileContent>()
            .HasOne(x => x.Type)
            .WithMany(x => x.Files)
            .IsRequired()
            .OnDelete(DeleteBehavior.Restrict);
        modelBuilder.Entity<EnabledExtension>()
            .HasOne(x => x.FileType)
            .WithMany(x => x.Extensions)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);


        modelBuilder.Entity<MemoryCategory>()
            .HasData(
                new { Id = 1, Name = "Family", Order = 1 },
                new { Id = 2, Name = "Carrier", Order = 2 },
                new { Id = 3, Name = "Studies", Order = 3 },
                new { Id = 4, Name = "Hobbies", Order = 4 },
                new { Id = 5, Name = "Friends", Order = 5 }
            );

        modelBuilder.Entity<FileType>()
            .HasData(
                new { Id = (int)FileTypeId.Image, Title = "Image" },
                new { Id = (int)FileTypeId.Video, Title = "Video" }
            );

        modelBuilder.Entity<EnabledExtension>()
            .HasData(
                new { Id = 1, MimeType = "image/png", FileTypeId = (int)FileTypeId.Image },
                new { Id = 2, MimeType = "image/jpeg", FileTypeId = (int)FileTypeId.Image },
                new { Id = 3, MimeType = "image/gif", FileTypeId = (int)FileTypeId.Image },
                new { Id = 4, MimeType = "video/mp4", FileTypeId = (int)FileTypeId.Video }
            );

        modelBuilder.Entity<UserFilm>()
            .HasOne(x => x.User)
            .WithOne(x => x.Film)
            .IsRequired()
            .OnDelete(DeleteBehavior.ClientCascade);
    }
}
