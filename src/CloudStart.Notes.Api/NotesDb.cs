using Microsoft.EntityFrameworkCore;

namespace CloudStart.Notes.Api;

// EF Core database context. SQLite keeps CloudStart 100% free:
// locally it's a file next to the app, on App Service it lives in /home (persistent storage).
public class NotesDb(DbContextOptions<NotesDb> options) : DbContext(options)
{
    public DbSet<Note> Notes => Set<Note>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Note>(note =>
        {
            note.Property(n => n.Title).HasMaxLength(200).IsRequired();
            note.Property(n => n.Content).HasMaxLength(4000);
        });
    }
}
