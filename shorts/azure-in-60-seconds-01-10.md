# Azure in 60 Seconds — Shorts 1–10

Format for every Short: vertical 9:16, 40–55 s, burned-in word-by-word captions, one simple animated visual, light background music.
- **HOOK** = first 3 seconds (on-screen text + voice)
- **VISUAL** = what's on screen
- **VOICE** = voiceover, written to be read at a natural pace (~130–140 words)
- **END CARD** = last 4 seconds, pointing to the long video (set it as the Short's "Related video")

Hashtags for all: `#azure #dotnet #cloudcomputing #behindthetap` + the service tag listed.

---

## 1. Resource Groups — "The folder that saves you from a ₹10,000 bill"
**HOOK (text):** Delete ONE thing → your whole Azure project is gone (in a good way)
**VISUAL:** A folder icon labelled "rg-shop-dev" filling up with icons (web app, database, storage). A hand drags the folder to a bin; all icons vanish. Then a bill showing ₹0.
**VOICE:**
"In Azure, everything you create — a website, a database, storage — has to live inside a resource group. Think of it as a folder for one project in one environment. Why does that matter? Three reasons. One: cleanup. When you're done experimenting, you delete the resource group, and everything inside is deleted with it. No forgotten database quietly charging you every month. Two: permissions. You can give a teammate access to just this one folder. Three: cost. Azure shows your bill per resource group, so you know exactly what each project costs. The pro tip: one project, one environment, one resource group. Name it like rg-projectname-dev. Your future self, and your wallet, will thank you."
**END CARD:** "See it live: CloudStart Ep 3"
**Tag:** #resourcegroups

---

## 2. App Service — "Run your website without touching a server"
**HOOK (text):** Your .NET app on a real URL. No server. ₹0.
**VISUAL:** Code folder → arrow → cloud with "App Service" → browser showing `yourapp.azurewebsites.net` with a padlock.
**VOICE:**
"Azure App Service is the easiest way to put a web app or API on the internet. You give it your code — .NET, Java, Node, Python — and Azure handles the servers, the operating system, security patches and HTTPS. You get a URL like yourapp dot azurewebsites dot net in minutes. Two words to know: the App Service plan is the computing power you rent, and the web app is your app running on it. Several apps can share one plan. And here's the best part for learners: there's a free tier, F1. It's limited — about an hour of CPU a day, and it sleeps when idle — but it's perfect for learning and demos. When you outgrow it, you scale up with one click."
**END CARD:** "Deploy one with me: CloudStart Ep 4"
**Tag:** #appservice

---

## 3. Microsoft Entra ID — "Azure's guest list"
**HOOK (text):** Azure Active Directory isn't gone. It got renamed.
**VISUAL:** A bouncer at a club door with a clipboard labelled "Entra ID". People and robot icons (apps) show badges to get in.
**VOICE:**
"If you've heard of Azure Active Directory, meet its new name: Microsoft Entra ID. It's the guest list for everything in Microsoft's cloud. It stores users, groups, and even applications — because apps need identities too. When you sign in to the Azure portal, Teams or Outlook at work, Entra ID is checking who you are. Here's the key thing juniors mix up: Entra ID answers 'who are you?' — that's authentication. What you're allowed to do is a separate question, answered by RBAC — that's authorization. Golden rule: give access to groups, not individual people. People change teams all the time; you just move them between groups."
**END CARD:** "Full setup: CloudStart Ep 3"
**Tag:** #entraid

---

## 4. RBAC — "Why Azure said AuthorizationFailed"
**HOOK (text):** "Does not have authorization to perform action" — here's why.
**VISUAL:** Three boxes appear one by one: WHO (person icon) + WHAT (Reader / Contributor / Owner) + WHERE (subscription → resource group → resource).
**VOICE:**
"Got the error 'does not have authorization to perform action' in Azure? That's RBAC — role-based access control. Every permission in Azure is three things. Who: a user, a group or an app. What: a role. Reader can only look. Contributor can create and change things, but can't give access to others. Owner can do everything. And where: the scope — a whole subscription, one resource group, or a single resource. So the error means one of those three is wrong: wrong person, a role that's too small, or access at the wrong level. Best practice is called least privilege: give the smallest role, at the smallest scope, that gets the job done. Interviewers love this question."
**END CARD:** "Try it yourself: CloudStart Ep 3"
**Tag:** #rbac

---

## 5. Budgets — "The ₹100 alarm every cloud beginner needs"
**HOOK (text):** Do this BEFORE you create anything in Azure.
**VISUAL:** Cost Management screen; a budget bar filling up 50% → email icon pops → 90% → another email → forecast line crossing 100% → warning.
**VOICE:**
"Before you create a single thing in Azure, create a budget. Go to Cost Management, Budgets, Add. Set a monthly amount — I use one hundred rupees for learning — and add alerts. Email me at 50 percent. Email me at 90 percent. And the clever one: email me when the forecast says I'll go over 100 percent, so you're warned before it happens, not after. Now the catch nobody tells you: a budget only sends emails. It doesn't switch anything off. So combine it with two habits: delete your resource group after every practice session, and always pick the free tier when you create something. Budget plus habits equals no surprise bills."
**END CARD:** "Set it up with me: CloudStart Ep 2"
**Tag:** #azurecost

---

## 6. Azure Policy — "The security guard for your subscription"
**HOOK (text):** Azure blocked my deployment. And I'm glad it did.
**VISUAL:** A request arrow flies towards a door; a guard icon labelled "Policy" checks a rulebook ("Region = Central India only", "Must have project tag") and stamps DENIED in red.
**VOICE:**
"Azure Policy is a security guard that checks every request before anything gets created. You set the rules, and anything that breaks them is denied on the spot. Real examples: only allow resources in India regions. Every resource group must have an owner tag. No expensive VM sizes. Storage accounts must not be public. There are hundreds of built-in rules, so you rarely write your own. Policy also scans what already exists and shows you a compliance score. This is how big companies stop mistakes before they cost money or cause a security incident. And for learners, it's a great way to protect your free tier from your own typos."
**END CARD:** "Watch it block me: CloudStart Ep 5"
**Tag:** #azurepolicy

---

## 7. Key Vault — "Stop putting passwords in appsettings.json"
**HOOK (text):** Your password is in GitHub. Here's how to never do that again.
**VISUAL:** appsettings.json with a password highlighted red → it flies into a vault icon → the app fetches it with a key icon labelled "Managed Identity".
**VOICE:**
"Ever pushed a password or API key to GitHub by accident? Bots scan public repos for exactly that, within minutes. Azure Key Vault is a safe for secrets, keys and certificates. Your app doesn't store the secret at all — it asks Key Vault for it at runtime. Then you ask: but how does the app log in to Key Vault without a password? With a managed identity. Azure gives your app its own identity, and you grant that identity permission to read secrets. No password anywhere in your code or config. Key Vault also logs every access and supports rotating secrets. In .NET, it's a couple of lines to plug Key Vault into your configuration."
**END CARD:** "Coming up in ShopSwift"
**Tag:** #keyvault

---

## 8. Blob Storage — "Where Netflix-style files live"
**HOOK (text):** Where do apps store millions of photos and videos?
**VISUAL:** A huge warehouse of boxes (blobs) inside rooms (containers) inside a building (storage account). Images and videos flying in.
**VOICE:**
"Databases are great for rows of data, but terrible for photos, videos, PDFs and backups. That's what Azure Blob Storage is for. Blob means 'binary large object' — basically any file. The structure is simple: a storage account holds containers, and containers hold blobs. Each file gets its own URL. It scales to billions of files, and you pay mainly for what you store, with cheaper tiers for files you rarely open: hot, cool, cold and archive. Product images in an online store, user profile photos, video recordings, log archives — they all go in Blob Storage. And from .NET, uploading a file is about three lines of code."
**END CARD:** "We use it in ShopSwift & StreamForge"
**Tag:** #blobstorage

---

## 9. Azure SQL Database — "SQL Server without the server"
**HOOK (text):** Same SQL Server. Zero patching. Can even pause itself.
**VISUAL:** A SQL Server box with a spanner and a calendar of patch days crossed out → becomes a cloud icon "Azure SQL" with a sleep/pause button.
**VOICE:**
"Azure SQL Database is SQL Server as a service. Same T-SQL, same Entity Framework Core code, same SQL Server Management Studio — but Microsoft runs the server: patching, backups, high availability. You just use the database. There's a serverless option that scales up when busy and can pause itself when idle, so you only pay for compute while it's actually working. And there's a free monthly allowance for serverless that's enough for learning projects. For .NET developers, it's usually the first cloud database you'll meet at work. And the best practice: connect with Entra ID and managed identity, so there's no SQL password in your connection string at all."
**END CARD:** "Hands-on in ShopSwift"
**Tag:** #azuresql

---

## 10. Service Bus — "The restaurant kitchen of your app"
**HOOK (text):** Why big apps don't do everything at once.
**VISUAL:** Restaurant: a waiter pins order tickets on a rail (queue); chefs take them one by one. Then the same picture with "Orders API → Service Bus → Worker".
**VOICE:**
"Picture a restaurant. The waiter doesn't cook your food while you wait at the counter. They pin your order on a rail, and the kitchen picks it up when it's ready. That rail is Azure Service Bus. Your web app drops a message — 'new order' — and returns immediately. A background worker picks the message up and does the slow work: payment, email, invoice. If the worker crashes, the message waits safely on the rail. If a hundred orders arrive at once, they queue up instead of crashing your site. Queues are for one receiver. Topics are for many receivers — like the kitchen and the billing desk both getting a copy of the same order."
**END CARD:** "Built for real in ShopSwift & StreamForge"
**Tag:** #servicebus

---

## Production notes
- Shorts 1–6 can go out right after the matching CloudStart episodes; 7–10 tease ShopSwift.
- Suggested posting order (one a day): 1, 5, 2, 3, 4, 6, 8, 9, 7, 10.
- Pin a comment on each: "Full step-by-step Azure course playlist 👉 <playlist link>".
