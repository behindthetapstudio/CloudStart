using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.EntityFrameworkCore;

namespace CloudStart.Notes.Api;

public static class NoteEndpoints
{
    public static RouteGroupBuilder MapNoteEndpoints(this IEndpointRouteBuilder app)
    {
        var group = app.MapGroup("/api/notes").WithTags("Notes");

        // GET /api/notes  -> newest first
        group.MapGet("/", async (NotesDb db) =>
            await db.Notes.AsNoTracking()
                .OrderByDescending(n => n.CreatedAtUtc)
                .ToListAsync());

        // GET /api/notes/5
        group.MapGet("/{id:int}", async Task<Results<Ok<Note>, NotFound>> (int id, NotesDb db) =>
            await db.Notes.FindAsync(id) is { } note
                ? TypedResults.Ok(note)
                : TypedResults.NotFound());

        // POST /api/notes
        group.MapPost("/", async Task<Results<Created<Note>, ValidationProblem>> (NoteRequest request, NotesDb db, ILogger<Program> logger) =>
        {
            if (Validate(request) is { } errors)
                return TypedResults.ValidationProblem(errors);

            var note = new Note { Title = request.Title.Trim(), Content = request.Content?.Trim() };
            db.Notes.Add(note);
            await db.SaveChangesAsync();

            // This log line shows up in App Service "Log stream" in Episode 4.
            logger.LogInformation("Created note {NoteId} with title {Title}", note.Id, note.Title);
            return TypedResults.Created($"/api/notes/{note.Id}", note);
        });

        // PUT /api/notes/5
        group.MapPut("/{id:int}", async Task<Results<Ok<Note>, NotFound, ValidationProblem>> (int id, NoteRequest request, NotesDb db) =>
        {
            if (Validate(request) is { } errors)
                return TypedResults.ValidationProblem(errors);

            var note = await db.Notes.FindAsync(id);
            if (note is null) return TypedResults.NotFound();

            note.Title = request.Title.Trim();
            note.Content = request.Content?.Trim();
            note.UpdatedAtUtc = DateTime.UtcNow;
            await db.SaveChangesAsync();
            return TypedResults.Ok(note);
        });

        // DELETE /api/notes/5
        group.MapDelete("/{id:int}", async Task<Results<NoContent, NotFound>> (int id, NotesDb db) =>
        {
            var deleted = await db.Notes.Where(n => n.Id == id).ExecuteDeleteAsync();
            return deleted == 0 ? TypedResults.NotFound() : TypedResults.NoContent();
        });

        return group;
    }

    private static Dictionary<string, string[]>? Validate(NoteRequest request)
    {
        var errors = new Dictionary<string, string[]>();
        if (string.IsNullOrWhiteSpace(request.Title))
            errors["title"] = ["Title is required."];
        else if (request.Title.Length > 200)
            errors["title"] = ["Title must be 200 characters or fewer."];
        if (request.Content is { Length: > 4000 })
            errors["content"] = ["Content must be 4000 characters or fewer."];
        return errors.Count == 0 ? null : errors;
    }
}
