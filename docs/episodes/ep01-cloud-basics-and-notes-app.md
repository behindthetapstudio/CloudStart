# Ep 1 – What Is the Cloud? + Build the .NET App We'll Put on Azure

**Playlist:** CloudStart – Azure from Zero (Project 0)
**Target length:** 22–26 min · **Level:** absolute beginner · **Git tag at the end:** `ep01`
**Viewer ends with:** the CloudStart Notes app running on their own laptop.

**Prerequisites on screen:** .NET 10 SDK, Visual Studio 2026 or VS Code with C# Dev Kit. No Azure account yet.

## Chapters (paste into the YouTube description)
```
00:00 What we're building in this course
01:30 What "the cloud" actually means
05:00 IaaS vs PaaS vs SaaS with one simple example
08:00 What Azure is (and what it costs)
10:00 Create the Notes API project
14:00 The Note model and the database (SQLite)
17:00 The endpoints: list, create, update, delete
21:00 The tiny web page + running it
24:00 What's next
```

---

## Script

**[SCREEN: Finished app running on azurewebsites.net, adding a note]**
VOICE: This little notes app is running on Microsoft Azure. Not on my laptop — in a Microsoft data centre. By the end of this six-part series, you'll have your own copy running there too, and it will cost you exactly zero rupees. No prior cloud knowledge needed. If you know a little C#, you're ready.

**[SCREEN: Course map – 6 episodes]**
VOICE: Here's the plan. Today we understand what the cloud is and build the app locally. Episode 2, we create an Azure account the safe way, with alerts so you never get a surprise bill. Episode 3, how Azure is organised and how access works. Episode 4, we deploy by clicking in the portal. Episode 5, the same thing with commands. And Episode 6, we automate it fully with Bicep and GitHub Actions — the way real teams do it.

**[SCREEN: Animated diagram – your laptop vs a data centre]**
VOICE: So what is "the cloud"? It's simply someone else's computers that you rent over the internet. Instead of buying a server, putting it in a room, keeping it cool and patching it every month, you ask Microsoft for computing power, use it for as long as you need, and pay only for what you use — or nothing, if you stay inside the free limits.

**[SCREEN: Pizza analogy – make at home / take-and-bake / delivery]**
VOICE: You'll hear three words a lot: IaaS, PaaS and SaaS. Think pizza. Making pizza at home from scratch is like having your own server — you do everything. IaaS, infrastructure as a service, is like buying a pizza base and toppings: Azure gives you a virtual machine, but you install and patch everything on it. PaaS, platform as a service, is like ordering delivery: you just choose what you want, and someone else handles the kitchen. That's Azure App Service, which we'll use in this series — you give it your code, it runs it. And SaaS is eating at the restaurant: a finished product like Outlook or Teams.

**[SCREEN: azure.microsoft.com – product list scrolling]**
VOICE: Azure is Microsoft's cloud, with over two hundred services: hosting, databases, AI, networking, security. Don't panic — nobody uses all of them on day one. In this channel's Azure program we'll go through around ninety of them, one real project at a time. And about cost: many services have free monthly amounts, and in Episode 2 I'll show you exactly how to stay at zero.

**[SCREEN: Terminal]**
VOICE: Enough theory. Let's build the app. Open a terminal and create a new folder and a web project.
```bash
mkdir CloudStart && cd CloudStart
dotnet new web -n CloudStart.Notes.Api -o src/CloudStart.Notes.Api
dotnet new sln -n CloudStart
dotnet sln add src/CloudStart.Notes.Api
```
VOICE: "dotnet new web" gives us the smallest possible ASP.NET Core app. Now two packages: one for OpenAPI documentation, and Entity Framework Core with SQLite as our database.
```bash
cd src/CloudStart.Notes.Api
dotnet add package Microsoft.AspNetCore.OpenApi
dotnet add package Microsoft.EntityFrameworkCore.Sqlite
```

**[SCREEN: Note.cs]**
VOICE: Why SQLite? It's a database that lives in a single file. No server to set up, and it's free on Azure too — App Service gives every app a persistent folder called /home. Later projects use proper cloud databases like Azure SQL and Cosmos DB. Now the model: a Note has an Id, a Title, optional Content, and timestamps. Below it, a small record called NoteRequest — that's what the browser sends us. We never let the client set the Id or the dates.

**[SCREEN: NotesDb.cs]**
VOICE: Next, the database context. One DbSet for notes, and two rules: title is required and at most 200 characters, content at most 4000.

**[SCREEN: NoteEndpoints.cs]**
VOICE: Now the endpoints. We group them under /api/notes. GET returns all notes, newest first. GET with an id returns one note, or 404 Not Found. POST validates the input, saves the note, writes a log line — remember this log line, we'll see it live in Azure in Episode 4 — and returns 201 Created. PUT updates. DELETE removes, using ExecuteDeleteAsync, which deletes in a single SQL statement.
VOICE: Notice the Validate method. If the title is empty, we return a proper 400 response with a clear error message. Good APIs tell the caller exactly what went wrong.

**[SCREEN: Program.cs]**
VOICE: Program.cs wires it all up. The connection string comes from configuration. Locally that's appsettings.json; in Azure it'll come from an App Service setting — same code, different value. That's a key cloud idea: configuration lives outside the code.
VOICE: On startup we create the database file if it doesn't exist. Then: static files for our web page, OpenAPI at /openapi/v1.json, a health check at /health — Azure will use that later to ask "is the app alive?" — and an /api/info endpoint that tells us which environment and which server answered. Watch that one change when we move to the cloud.

**[SCREEN: wwwroot/index.html, then browser]**
VOICE: Finally a tiny web page in wwwroot so we have something nice to look at. It calls our API with fetch. Let's run it.
```bash
dotnet run
```
VOICE: Open localhost:5080. Environment: Development. Region: local. Server: my machine's name. Add a note… it appears. Refresh — still there, because it's saved in notes.db. Try an empty title — we get our validation error.

**[SCREEN: notes.http in the editor, sending requests]**
VOICE: In the repo there's also a notes.http file, so you can test every endpoint straight from Visual Studio or VS Code without Postman.

**[SCREEN: Diagram – laptop → Azure, "Region: local" becoming "Region: Central India"]**
VOICE: So right now, this app only exists on my laptop. If I close it, it's gone for everyone. Over the next five episodes we'll put it on Azure — with a real URL, HTTPS, logs, monitoring, security and full automation — without spending anything.

**[SCREEN: GitHub repo, tag ep01]**
VOICE: All the code is on GitHub — link in the description. Check out the tag ep01 to get exactly what we built today. Next episode: creating your Azure account the safe way. See you there.

---

## Short cut from this episode
"IaaS vs PaaS vs SaaS explained with pizza" — the 05:00–08:00 segment, re-cut vertical.
