#!/usr/bin/env bash
# Episode 6 - let GitHub Actions deploy to Azure WITHOUT storing any password.
# Creates an app registration that trusts tokens from YOUR repo's main branch only (OIDC / federated credential)
# and gives it Contributor on the CloudStart resource group only.
#
# Usage: ./scripts/ep06-github-oidc.sh <github-owner>/<repo>     e.g. behindthetapstudio/CloudStart
set -euo pipefail
source "$(dirname "$0")/variables.sh"

REPO="${1:?Pass the GitHub repo, e.g. behindthetapstudio/CloudStart}"
SUB_ID=$(az account show --query id -o tsv)
TENANT_ID=$(az account show --query tenantId -o tsv)

az group create --name "$RG" --location "$LOCATION" --tags $TAGS -o none

# 1. App registration + service principal (the "identity" GitHub will use)
APP_ID=$(az ad app create --display-name "gh-cloudstart-deploy" --query appId -o tsv)
az ad sp create --id "$APP_ID" -o none || true   # ignore if it already exists

# 2. Trust GitHub's token for pushes to main
az ad app federated-credential create --id "$APP_ID" --parameters "{
  \"name\": \"github-main\",
  \"issuer\": \"https://token.actions.githubusercontent.com\",
  \"subject\": \"repo:${REPO}:ref:refs/heads/main\",
  \"audiences\": [\"api://AzureADTokenExchange\"]
}" -o none

# 3. Least privilege: Contributor on ONE resource group
RG_ID=$(az group show --name "$RG" --query id -o tsv)
az role assignment create --assignee "$APP_ID" --role "Contributor" --scope "$RG_ID" -o none

echo
echo "Add these as GitHub repository VARIABLES (Settings > Secrets and variables > Actions > Variables)."
echo "They are IDs, not passwords: with OIDC there is no secret to store at all."
echo "  AZURE_CLIENT_ID       = $APP_ID"
echo "  AZURE_TENANT_ID       = $TENANT_ID"
echo "  AZURE_SUBSCRIPTION_ID = $SUB_ID"
echo
echo "Or with the GitHub CLI:"
echo "  gh variable set AZURE_CLIENT_ID --body $APP_ID --repo $REPO"
echo "  gh variable set AZURE_TENANT_ID --body $TENANT_ID --repo $REPO"
echo "  gh variable set AZURE_SUBSCRIPTION_ID --body $SUB_ID --repo $REPO"
