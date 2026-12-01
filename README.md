# ☁️ CloudStart — Azure from Zero (Project 0)

Part of the **Behind the Tap** free Azure program for .NET developers.
A tiny .NET 10 Notes API that goes from your laptop to Azure in 6 episodes, on the free tier, for **₹0**.

| Ep | Topic | Checkpoint | Script |
|----|-------|---------|--------|
| 1 | What the cloud is + build the Notes app locally | `ep01` | [docs/episodes/ep01](docs/episodes/ep01-cloud-basics-and-notes-app.md) |
| 2 | Azure free account + budget & cost safety net | `ep02` | [docs/episodes/ep02](docs/episodes/ep02-free-account-and-safety-net.md) |
| 3 | Subscriptions, resource groups, tags, Entra ID, RBAC | `ep03` | [docs/episodes/ep03](docs/episodes/ep03-structure-entra-rbac.md) |
| 4 | Deploy to App Service (F1) from the portal, logs, SSH, metrics | `ep04` | [docs/episodes/ep04](docs/episodes/ep04-deploy-app-service-portal.md) |
| 5 | Azure CLI, Cloud Shell, Azure Policy | `ep05` | [docs/episodes/ep05](docs/episodes/ep05-cli-cloud-shell-policy.md) |
| 6 | Bicep, Application Insights, managed identity, GitHub Actions with OIDC | `ep06` | [docs/episodes/ep06](docs/episodes/ep06-bicep-github-actions.md) |

Stuck? Every episode has a checkpoint tag (see Releases): `git checkout epNN` gives you the code exactly as it was at the end of that episode.

## Azure services covered
Portal · Cloud Shell · Azure CLI · Subscriptions, management groups & tags · Resource Manager & Bicep · Microsoft Entra ID · RBAC · Cost Management & Budgets · Azure Policy · Azure Advisor · App Service (F1) · Azure Monitor · Log Analytics · Application Insights · Managed Identity

## Run it locally
Requires the [.NET 10 SDK](https://dotnet.microsoft.com/download).
```bash
dotnet run --project src/CloudStart.Notes.Api
# open http://localhost:5080
```
Endpoints: `GET/POST /api/notes`, `GET/PUT/DELETE /api/notes/{id}`, `GET /api/info`, `GET /health`, `GET /openapi/v1.json`.
Try them all with `src/CloudStart.Notes.Api/notes.http`.

## Deploy to Azure
1. Nothing to rename: the web app name is made unique automatically from your subscription ID (`cloudstart-notes-<first 8 chars>`).
2. **Quick (CLI):** `./scripts/ep05-deploy-cli.sh`
3. **Proper (Bicep):**
   ```bash
   az group create -n rg-cloudstart-dev -l centralindia --tags project=cloudstart env=dev owner=behindthetap
   az deployment group create -g rg-cloudstart-dev -f infra/main.bicep -p infra/main.bicepparam
   ```
4. **Automatic (GitHub Actions):** `./scripts/ep06-github-oidc.sh <owner>/<repo>`, add the 3 IDs it prints as repository **variables**, push to `main`. Until then the workflow only builds (the deploy job is skipped).

## Keep it free
- Create the budget first: `az deployment sub create -l centralindia -f infra/budget.bicep -p contactEmail=you@example.com`
- Always the **F1** tier for App Service.
- After every session: `./scripts/cleanup.sh` (add `--all` to also remove policies, the test user/group and the GitHub app registration).

## Notes
- SQLite lives in `/home/data/notes.db` on App Service, which survives restarts and redeploys. It's fine for learning; real projects (ShopSwift onwards) use Azure SQL / Cosmos DB.
- The F1 tier sleeps when idle, so the first request after a while is slow. That's expected.
