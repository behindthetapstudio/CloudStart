#!/usr/bin/env bash
# Run at the END of every recording session. Deleting the resource group deletes everything inside it.
# Kept: budget, policies, Entra ID users/groups (they're free). Remove those too with --all.
set -euo pipefail
source "$(dirname "$0")/variables.sh"

if az group exists --name "$RG" | grep -q true; then
  az group delete --name "$RG" --yes --no-wait
  echo "Deleting $RG in the background (takes 1-3 minutes)."
else
  echo "$RG does not exist - nothing to delete."
fi

if [[ "${1:-}" == "--all" ]]; then
  az policy assignment delete --name "allowed-locations" || true
  az policy assignment delete --name "require-project-tag" || true
  DOMAIN=$(az rest --method get --url https://graph.microsoft.com/v1.0/domains --query "value[?isDefault].id | [0]" -o tsv)
  az ad user delete --id "junior.dev@$DOMAIN" || true
  az ad group delete --group "Junior Developers" || true
  az ad app list --display-name "gh-cloudstart-deploy" --query "[].id" -o tsv | xargs -r -n1 az ad app delete --id
  echo "Removed policies, test user/group and the GitHub deploy app registration."
fi
