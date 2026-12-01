namespace CloudStart.Notes.Api;

// A single note. Kept deliberately small so juniors can focus on Azure, not on the domain.
public class Note
{
    public int Id { get; set; }
    public required string Title { get; set; }
    public string? Content { get; set; }
    public DateTime CreatedAtUtc { get; set; } = DateTime.UtcNow;
    public DateTime? UpdatedAtUtc { get; set; }
}

// What the client sends when creating or updating a note.
public record NoteRequest(string Title, string? Content);
