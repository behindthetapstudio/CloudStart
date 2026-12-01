# Ep 4 – Deploy Your First .NET App to Azure App Service (Free Tier)

**Target length:** 25–30 min · **Git tag:** `ep04`
**Viewer ends with:** CloudStart Notes live at `https://<name>.azurewebsites.net` on the F1 free tier, with settings, logs and metrics understood.

## Chapters
```
00:00 From localhost to a real URL
01:30 App Service plan vs Web App
04:00 Creating the web app (free tier!)
09:00 Publishing from Visual Studio / VS Code
13:00 It's live – what changed?
15:00 Environment variables (connection string)
18:00 Log stream: watching our log line live
21:00 SSH into the container and find notes.db
23:30 Metrics + Azure Monitor basics
26:30 Cleanup
```

---

## Script

**[SCREEN: localhost:5080 → azurewebsites.net side by side]**
VOICE: Today our Notes app leaves my laptop and gets a real HTTPS address that anyone in the world can open. We'll use Azure App Service on the free tier, so this costs nothing.

**[SCREEN: Diagram – App Service plan (the building) with Web Apps (flats) inside]**
VOICE: Two terms first. An App Service plan is the machine power you rent — CPU, memory, price tier. A Web App is your application running on that plan. Think of the plan as a building and web apps as flats inside it; several apps can share one plan. The plan is what costs money — and the F1 tier costs nothing, with limits: about an hour of CPU time per day, 1 GB of memory, and it sleeps when idle. Perfect for learning.

**[SCREEN: Portal → Create a resource → Web App]**
VOICE: Portal, Create a resource, Web App. Subscription, then resource group: rg-cloudstart-dev from last episode. Name: this becomes your URL, so it must be unique in all of Azure — I'll use cloudstart-notes-btt — add your own name or initials to yours. Publish: Code. Runtime stack: .NET 10. Operating system: Linux. Region: Central India.
VOICE: Now the important part — the pricing plan. Create new plan, and click "Explore pricing plans". See all these options? Scroll to Free F1. Select it. Always double-check this screen; it's where money is spent or saved.
VOICE: Skip the other tabs for now — on Monitoring, turn Application Insights off today; we'll add it properly in Episode 6. Tags: project cloudstart, env dev. Review + create. Create. About a minute later: "Your deployment is complete". Go to resource.

**[SCREEN: Web App overview → click default domain]**
VOICE: Overview page. Here's the default domain. Click it… a placeholder page — Azure is ready and waiting for our code.

**[SCREEN: Visual Studio → right-click project → Publish]**
VOICE: Now we publish. In Visual Studio: right-click the project, Publish, Azure, Azure App Service (Linux), sign in, pick our web app, Finish, then Publish. VS Code users: install the Azure App Service extension, right-click the publish folder or project, Deploy to Web App. Either way, Azure receives a zip of our compiled app and starts it.

**[SCREEN: Browser – live app, add a note]**
VOICE: And… there it is. Live on the internet with HTTPS. Look at the info line: Environment: Production — App Service runs apps in Production by default. Region: Central India. Server: a machine name that isn't mine. Add a note. It works.

**[SCREEN: Phone opening the same URL]**
VOICE: Open it on your phone — same app, same notes. That's the cloud.

**[SCREEN: Web App → Settings → Environment variables]**
VOICE: Where is the database file? Our connection string says notes.db in the current folder. In App Service, the app's folder is replaced on every deploy — we'd lose our notes! The fix: App Service gives each app a persistent folder called /home. Environment variables → Add. Name: ConnectionStrings__Notes — with double underscore, which .NET reads as the colon in ConnectionStrings:Notes. Value: Data Source=/home/data/notes.db. Apply, confirm. The app restarts with the new setting. Same code, different config — exactly what we designed in Episode 1.

**[SCREEN: Monitoring → App Service logs → Application logging: File System → Log stream]**
VOICE: Now logs. App Service logs, turn Application logging to File System, save. Open Log stream. Go to the app, add a note called "hello from Azure"… and there's our log line from Episode 1: "Created note 3 with title hello from Azure". When something breaks in production, this is the first place you look.

**[SCREEN: Development Tools → SSH → ls /home/data]**
VOICE: Curious where the file actually is? Development Tools, SSH. You're now inside the Linux container running our app. ls /home/data — there's notes.db. This folder survives restarts and redeploys.

**[SCREEN: Overview → Monitoring charts → Metrics]**
VOICE: Last thing: metrics. Every Azure resource sends metrics to Azure Monitor for free. Requests, response time, HTTP 5xx errors, memory. Metrics, choose "Requests", and you'll see the spike from us testing. In Project 7 we'll build full dashboards and alerts.

**[SCREEN: Common error card – "HTTP Error 500.30 / Application Error"]**
VOICE: Two problems you might hit. If you see "Application Error", open Log stream — usually a wrong setting or the wrong runtime. And if the site is slow on first load, that's the free tier waking up from sleep. Normal.

**[SCREEN: Cost Management → rg-cloudstart-dev = ₹0]**
VOICE: Cost check: zero. Now cleanup. Next episode we recreate all of this with five commands, so delete the resource group: Resource groups → rg-cloudstart-dev → Delete resource group, type the name, delete. Everything inside goes with it.
VOICE: Episode 5: the Azure CLI, Cloud Shell, and Azure Policy — rules that stop expensive mistakes before they happen. See you there.

---

## Short cut from this episode
"Your .NET app on a real URL in 5 minutes — for ₹0".
