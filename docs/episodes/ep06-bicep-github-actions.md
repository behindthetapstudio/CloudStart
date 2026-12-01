# Ep 6 – Infrastructure as Code with Bicep + GitHub Actions (No Passwords!)

**Target length:** 28–32 min · **Git tag:** `ep06`
**Viewer ends with:** every push to `main` builds the app, deploys infrastructure with Bicep, deploys the app and smoke-tests it — with Application Insights and a managed identity — logged in via OIDC, no stored secret.

## Chapters
```
00:00 Scripts vs Infrastructure as Code
02:00 Bicep basics in 5 minutes
07:00 Reading main.bicep: logs, App Insights, plan, web app
14:00 Deploying Bicep from Cloud Shell
17:00 The password problem in CI/CD
19:00 OIDC: GitHub proves who it is
22:00 The workflow file, step by step
26:00 Push → watch it deploy
29:00 Application Insights first look
31:00 Project 0 wrap-up + cleanup
```

---

## Script

**[SCREEN: ep05 script next to main.bicep]**
VOICE: Our CLI script works, but it's a list of steps: do this, then this. Run it on a half-finished environment and things get messy. Infrastructure as Code flips it around: you describe what should exist, and Azure works out the steps. Run it once or a hundred times — same result. Azure's own language for this is Bicep.

**[SCREEN: Simple Bicep resource block, annotated]**
VOICE: A Bicep file is a list of resources. Each one has a symbolic name we use inside the file, a type with an API version, and properties. Parameters are inputs. Outputs are values we get back. That's 90 percent of Bicep.

**[SCREEN: infra/main.bicep scrolling]**
VOICE: Let's read our main.bicep. Parameters: location, defaulting to the resource group's region; the app name; and a version label. A tags variable — written once, used everywhere.
VOICE: First resource: a Log Analytics workspace — the place where logs are stored. The first 5 GB a month are free. Second: Application Insights connected to it — this tracks every request, error and response time in our API. Third: the App Service plan — F1, Free, Linux. Fourth: the web app itself. HTTPS only, .NET 10, FTP disabled, TLS 1.2. App settings: our connection string, the version, and the App Insights connection string plus one setting that switches on automatic monitoring — no code change needed.
VOICE: And see this: identity, SystemAssigned. That gives our web app its own identity in Entra ID, called a managed identity. We don't use it yet, but from ShopSwift onwards this is how apps talk to databases and Key Vault without any password. Outputs: the app name and URL.

**[SCREEN: Cloud Shell]**
```bash
az group create -n rg-cloudstart-dev -l centralindia --tags project=cloudstart env=dev owner=behindthetap
az deployment group create -g rg-cloudstart-dev -f infra/main.bicep -p infra/main.bicepparam
```
VOICE: Deploy it. Notice the group has its tag — our policy from last episode would block it otherwise. Two minutes later: four resources, exactly as described. Run the same command again — nothing changes, because everything already matches. That's what "declarative" means.

**[SCREEN: Diagram – GitHub → stored password → Azure (red X)]**
VOICE: Now automation. We want GitHub to deploy for us on every push. The old way: create a password for Azure and store it in GitHub. Passwords leak, expire and get copied into places they shouldn't. There's a better way.

**[SCREEN: Diagram – OIDC handshake]**
VOICE: It's called OIDC, or workload identity federation. We tell Entra ID: "trust tokens that GitHub issues for the main branch of this one repository". When the workflow runs, GitHub gives it a short-lived token saying "I'm repo X, branch main". Azure checks it against our trust rule and lets it in, for a few minutes. Nothing permanent is stored anywhere.

**[SCREEN: ./scripts/ep06-github-oidc.sh behindthetapstudio/CloudStart]**
VOICE: The script sets it up: an app registration called gh-cloudstart-deploy, a federated credential for repo:behindthetapstudio/CloudStart, ref main, and Contributor on our resource group only — least privilege again. It prints three IDs. Add them as GitHub repository variables: Settings, Secrets and variables, Actions, Variables tab. Notice they're variables, not secrets — they're just IDs. With OIDC there is literally no secret to store.

**[SCREEN: .github/workflows/deploy.yml]**
VOICE: The workflow. It runs on every push to main, or manually. permissions id-token: write — that's what allows GitHub to request the OIDC token. Job one, build: check out, install .NET 10, publish, upload the result as an artifact. Job two, deploy: it only runs once those variables exist, so the repo stayed green before today. Then azure/login with our three IDs — no password field anywhere. Then az deployment group create runs our Bicep — infrastructure always matches the code — and passes the run number as the version. Then deploy the app. And finally a smoke test: curl /health, fail the pipeline if the app isn't healthy.
VOICE: One gotcha I hit so you don't have to: if you add "environment:" to the deploy job, the token changes and login fails with an error about no matching federated identity. The comment in the file explains it.

**[SCREEN: Edit index.html title → commit → push → Actions tab]**
VOICE: Let's prove it. Change the page heading, commit, push. The Actions tab: build… deploy… smoke test green. Refresh the site: new heading, and Version: run-1. From now on, a push is a release.

**[SCREEN: Application Insights → Live metrics, Failures, Performance]**
VOICE: Open Application Insights. Live metrics: click around the app and watch requests appear in real time. Performance shows the slowest endpoints. Failures shows errors with the full detail. We'll go much deeper in later projects.

**[SCREEN: Recap – 12 services learned]**
VOICE: That's Project 0 done. You've used the portal, Cloud Shell, Azure CLI, subscriptions, resource groups and tags, Entra ID, RBAC, Cost Management and budgets, Azure Policy, Advisor, App Service, Azure Monitor, Log Analytics, Application Insights, Bicep and managed identity — and spent nothing.

**[SCREEN: ./scripts/cleanup.sh]**
VOICE: Cleanup: run the cleanup script. Next up is Project 1, ShopSwift — a real e-commerce store, from one app to microservices, with databases, queues, search, serverless functions and Kubernetes. See you there.

---

## Short cut from this episode
"Deploy to Azure from GitHub with ZERO passwords (OIDC)".
