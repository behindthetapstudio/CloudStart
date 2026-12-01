#!/usr/bin/env bash
# Episode 3 - Entra ID users, groups and RBAC.
# Creates a "Junior Developers" group, a test user in it, a tagged resource group,
# and gives the group READ-ONLY access to just that resource group (least privilege).
set -euo pipefail
source "$(dirname "$0")/variables.sh"

# Your tenant's default domain, e.g. contoso.onmicrosoft.com
DOMAIN=$(az rest --method get --url https://graph.microsoft.com/v1.0/domains \
  --query "value[?isDefault].id | [0]" -o tsv)
echo "Tenant domain: $DOMAIN"

# 1. Resource group with tags (tags = who owns it, what it's for, how to find it in the bill)
az group create --name "$RG" --location "$LOCATION" --tags $TAGS -o table

# 2. A group for juniors. Always give access to GROUPS, not to individual people.
GROUP_ID=$(az ad group create --display-name "Junior Developers" \
  --mail-nickname "junior-developers" --query id -o tsv)

# 3. A test user (you'll sign in as this user in a private browser window)
read -rsp "Password for the test user (min 8 chars, mixed case + number): " PASSWORD; echo
USER_ID=$(az ad user create --display-name "Junior Dev" \
  --user-principal-name "junior.dev@$DOMAIN" \
  --password "$PASSWORD" --force-change-password-next-sign-in true \
  --query id -o tsv)
az ad group member add --group "$GROUP_ID" --member-id "$USER_ID"

# 4. RBAC: Reader on ONE resource group only
RG_ID=$(az group show --name "$RG" --query id -o tsv)
az role assignment create --assignee-object-id "$GROUP_ID" \
  --assignee-principal-type Group --role "Reader" --scope "$RG_ID" -o table

echo "Done. Sign in as junior.dev@$DOMAIN at https://portal.azure.com (private window):"
echo " - they can SEE $RG"
echo " - they can NOT create or delete anything, and can NOT see other resource groups."
