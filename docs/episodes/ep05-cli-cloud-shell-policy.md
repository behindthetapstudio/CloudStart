# Ep 5 – The Same Deployment in a Few Commands: Azure CLI, Cloud Shell & Azure Policy

**Target length:** 22–26 min · **Git tag:** `ep05`
**Viewer ends with:** the app redeployed by `scripts/ep05-deploy-cli.sh`, and two Azure Policies that block wrong regions and untagged resource groups.

## Chapters
```
00:00 Why clicking doesn't scale
01:30 Cloud Shell: a free terminal in your browser
04:00 Azure CLI basics: az, groups, --help, -o table
07:00 Deploying CloudStart with commands
13:00 Reading the script line by line
16:00 Azure Policy: guardrails
19:00 Assigning "Allowed locations" + "Require a tag"
22:00 Watching Policy say NO
24:00 Cleanup
```

---

## Script

**[SCREEN: Fast-forward montage of Ep 4 clicking]**
VOICE: Last episode took about fifteen minutes of clicking. Now imagine doing that for three environments, every week, without a single mistake. That's why professionals use commands. Today, the same deployment in a few commands — and guardrails so mistakes can't happen.

**[SCREEN: Portal → Cloud Shell icon → Bash]**
VOICE: Click the Cloud Shell icon. Choose Bash. If it asks about storage, choose "No storage account required" — that keeps it free; files just won't be saved between sessions. Cloud Shell is a small Linux machine with the Azure CLI, Git and the .NET SDK already installed, and you're already logged in.

**[SCREEN: Cloud Shell typing]**
VOICE: Every Azure CLI command starts with az. az account show — which subscription am I in? az group list -o table — the -o table makes output readable. And if you're ever stuck, add --help to anything: az webapp --help.

**[SCREEN: git clone + cd]**
VOICE: Let's get our code into Cloud Shell.
```bash
git clone https://github.com/behindthetapstudio/CloudStart.git
cd CloudStart
git checkout ep05
```

**[SCREEN: scripts/variables.sh in editor (`code scripts/variables.sh`)]**
VOICE: First, variables.sh. All our names in one place: region, resource group, plan, tags, and the app name. App names must be unique across all of Azure, so the script adds the first eight characters of your subscription ID — unique for every viewer, nothing to edit.

**[SCREEN: Run ./scripts/ep05-deploy-cli.sh]**
VOICE: Now run the deploy script.
```bash
chmod +x scripts/*.sh
./scripts/ep05-deploy-cli.sh
```
VOICE: While it runs, let's read it. Step one: az group create — the resource group with our tags. Step two: az appservice plan create with --is-linux and --sku F1 — the free tier, written explicitly so nobody picks a paid one by accident. Step three: az webapp create with the .NET 10 runtime. Step four: settings — HTTPS only, FTP disabled because it's an old insecure protocol, and our connection string pointing at /home/data, the lesson from last episode, now automatic. Step five: dotnet publish and zip. Step six: az webapp deploy uploads the zip.
VOICE: Done. Open the URL — the info line now says Version: ep05-cli. Same app, zero clicks, and I can run this again tomorrow and get exactly the same result.

**[SCREEN: Diagram – Policy as a security guard at the door]**
VOICE: Now, guardrails. Azure Policy is like a security guard at the door of your subscription. Before anything is created, Policy checks the rules. Break a rule, and the request is denied — before it costs anything. Hundreds of rules are built in.

**[SCREEN: Portal → Policy → Definitions → search "Allowed locations"]**
VOICE: Let's find two built-in ones. "Allowed locations" — only let resources be created in regions we choose. And "Require a tag on resource groups" — every resource group must have a project tag. In the portal you'd click Assign; we'll use our script.

**[SCREEN: Run ./scripts/ep05-policy.sh]**
```bash
./scripts/ep05-policy.sh
```
VOICE: The script assigns both at subscription level, so they apply to everything below — remember the hierarchy from Episode 3. Policies can take up to about fifteen minutes to start enforcing, so I've skipped ahead.

**[SCREEN: Two failing commands]**
```bash
az group create -n rg-no-tag -l centralindia
az group create -n rg-cloudstart-dev -l centralindia --tags project=cloudstart env=dev
az storage account create -n stwrongregion$RANDOM -g rg-cloudstart-dev -l eastus
```
VOICE: Create a group without a tag: RequestDisallowedByPolicy. Now a properly tagged group in Central India, and inside it, a storage account in East US: denied again. One detail interviewers like: "Allowed locations" checks resources, not resource groups themselves; there's a separate built-in policy for resource group locations. This is how companies stop a junior from accidentally spinning up an expensive server on the other side of the world. And in our case, it protects our free tier.

**[SCREEN: Policy → Compliance]**
VOICE: Policy also reports on existing resources. The Compliance page shows what follows the rules and what doesn't. Our resource group is compliant — it has its tag.

**[SCREEN: ./scripts/cleanup.sh]**
VOICE: Cost check: zero. Cleanup is one script now too.
```bash
./scripts/cleanup.sh
```
VOICE: It deletes the resource group. The policies stay — they're free and they keep protecting us for the rest of the course. Next episode, the professional finale: Infrastructure as Code with Bicep, and automatic deployments from GitHub with no passwords stored anywhere. See you there.

---

## Short cut from this episode
"Azure Policy blocked my deployment — and that's a good thing".
