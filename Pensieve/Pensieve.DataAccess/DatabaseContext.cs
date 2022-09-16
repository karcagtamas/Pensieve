using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.Film;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.DataAccess.Enums;

namespace Pensieve.DataAccess;

public class DatabaseContext : IdentityDbContext<User, Role, string>
{
    public DbSet<RefreshToken> RefreshTokens { get; set; } = default!;


    public DbSet<Memory> Memories { get; set; } = default!;
    public DbSet<MemoryCategory> MemoryCategories { get; set; } = default!;
    public DbSet<MemoryFile> MemoryFiles { get; set; } = default!;
    public DbSet<FileContent> Files { get; set; } = default!;
    public DbSet<FileType> FileTypes { get; set; } = default!;
    public DbSet<EnabledExtension> EnabledExtensions { get; set; } = default!;
    public DbSet<Timeline> Timelines { get; set; } = default!;
    public DbSet<UserTimeline> UserTimelines { get; set; } = default!;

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
            .OnDelete(DeleteBehavior.Cascade);

        // Refresh token
        modelBuilder.Entity<RefreshToken>()
            .HasIndex(t => t.Token)
            .IsUnique();
        modelBuilder.Entity<RefreshToken>()
            .HasOne(x => x.User)
            .WithMany(x => x.RefreshTokens)
            .IsRequired()
            .OnDelete(DeleteBehavior.Cascade);

        // Memories
        modelBuilder.Entity<Memory>(memory =>
        {
            memory
                .HasOne(x => x.Creator)
                .WithMany(x => x.CreatedMemories)
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);
            memory
                .HasOne(x => x.Category)
                .WithMany(x => x.Memories)
                .IsRequired()
                .OnDelete(DeleteBehavior.Restrict);
            memory
                .HasOne(x => x.Timeline)
                .WithMany(x => x.Memories)
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);
        });
        modelBuilder.Entity<MemoryFile>()
            .HasKey(x => new { x.FileId, x.MemoryId });
        modelBuilder.Entity<MemoryFile>()
            .HasOne(x => x.Memory)
            .WithMany(x => x.Files)
            .IsRequired()
            .OnDelete(DeleteBehavior.Cascade);
        modelBuilder.Entity<MemoryFile>()
            .HasOne(x => x.File)
            .WithMany(x => x.Memories)
            .IsRequired()
            .OnDelete(DeleteBehavior.Cascade);

        // Timelines
        modelBuilder.Entity<Timeline>(timeline =>
        {
            timeline
                .HasOne(x => x.Creator)
                .WithMany(x => x.CreatedTimelines)
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);
        });
        modelBuilder.Entity<UserTimeline>(userTimeline =>
        {
            userTimeline.HasKey(x => new { x.UserId, x.TimelineId });
            userTimeline
                .HasOne(x => x.User)
                .WithMany(x => x.Timelines)
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);
            userTimeline
                .HasOne(x => x.Timeline)
                .WithMany(x => x.Users)
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);
        });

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
            .OnDelete(DeleteBehavior.Cascade);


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
            .OnDelete(DeleteBehavior.Cascade);
    }
}
