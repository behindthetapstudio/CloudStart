using CloudStart.Notes.Api;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// Connection string comes from appsettings.json locally,
// and from App Service "Environment variables" (ConnectionStrings__Notes) in Azure.
var connectionString = builder.Configuration.GetConnectionString("Notes")
    ?? "Data Source=notes.db";

builder.Services.AddDbContext<NotesDb>(options => options.UseSqlite(connectionString));
builder.Services.AddOpenApi();
builder.Services.AddProblemDetails();
builder.Services.AddHealthChecks();

var app = builder.Build();

// Create the database file on first start. (Migrations come later, in ShopSwift.)
using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<NotesDb>();
    var dbFolder = Path.GetDirectoryName(db.Database.GetDbConnection().DataSource);
    if (!string.IsNullOrEmpty(dbFolder)) Directory.CreateDirectory(dbFolder);
    db.Database.EnsureCreated();
}

app.UseExceptionHandler();
app.UseDefaultFiles();   // serves wwwroot/index.html at "/"
app.UseStaticFiles();

app.MapOpenApi();        // /openapi/v1.json
app.MapHealthChecks("/health");

// Small "about" endpoint: proves which environment and machine served the request.
app.MapGet("/api/info", (IWebHostEnvironment env, IConfiguration config) => new
{
    App = "CloudStart Notes",
    Environment = env.EnvironmentName,
    Machine = Environment.MachineName,
    Region = config["REGION_NAME"] ?? "local",   // App Service sets REGION_NAME automatically
    Version = config["APP_VERSION"] ?? "dev"
});

app.MapNoteEndpoints();

app.Run();
