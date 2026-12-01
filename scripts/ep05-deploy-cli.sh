#!/usr/bin/env bash
# Episode 5 - everything we clicked in Episode 4, as repeatable Azure CLI commands.
# Run from the repo root (Cloud Shell has the .NET SDK and Azure CLI preinstalled).
set -euo pipefail
source "$(dirname "$0")/variables.sh"

# 1. Resource group (safe to run again: create is idempotent)
az group create --name "$RG" --location "$LOCATION" --tags $TAGS -o table

# 2. App Service plan: Linux, FREE tier (F1). This is the "server" your app runs on.
az appservice plan create --name "$PLAN" --resource-group "$RG" \
  --location "$LOCATION" --is-linux --sku F1 --tags $TAGS -o table

# 3. The web app itself, on the .NET 10 runtime
az webapp create --name "$APP" --resource-group "$RG" --plan "$PLAN" \
  --runtime "DOTNETCORE:10.0" --tags $TAGS -o table

# 4. Settings: HTTPS only, no FTP, and where the SQLite file lives (/home survives restarts)
az webapp update --name "$APP" --resource-group "$RG" --https-only true -o none
az webapp config set --name "$APP" --resource-group "$RG" --ftps-state Disabled -o none
az webapp config appsettings set --name "$APP" --resource-group "$RG" --settings \
  "ConnectionStrings__Notes=Data Source=/home/data/notes.db" \
  "APP_VERSION=ep05-cli" -o none

# 5. Build and package the app
dotnet publish src/CloudStart.Notes.Api -c Release -o publish
(cd publish && zip -qr ../app.zip .)

# 6. Deploy the zip
az webapp deploy --name "$APP" --resource-group "$RG" --src-path app.zip --type zip

echo "Live at: https://$APP.azurewebsites.net"
