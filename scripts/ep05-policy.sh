#!/usr/bin/env bash
# Episode 5 - Azure Policy: guardrails that stop mistakes BEFORE they cost money.
#  1. Only allow resources in our chosen region(s)
#  2. Every resource group must have a "project" tag
set -euo pipefail
source "$(dirname "$0")/variables.sh"

SUB_ID=$(az account show --query id -o tsv)

# Built-in policy: "Allowed locations"
az policy assignment create \
  --name "allowed-locations" \
  --display-name "Learning: only allow $LOCATION" \
  --policy "e56962a6-4747-49cd-b67b-bf8b01975c4c" \
  --scope "/subscriptions/$SUB_ID" \
  --params "{\"listOfAllowedLocations\": {\"value\": [\"$LOCATION\", \"global\"]}}" -o table

# Built-in policy: "Require a tag on resource groups"
az policy assignment create \
  --name "require-project-tag" \
  --display-name "Learning: resource groups need a project tag" \
  --policy "96670d01-0a4d-4649-9c89-2d3abc0a5025" \
  --scope "/subscriptions/$SUB_ID" \
  --params '{"tagName": {"value": "project"}}' -o table

echo "Policies assigned. They can take up to ~15 minutes to start enforcing."
echo "Test it (should FAIL):  az group create -n rg-no-tag -l $LOCATION"
echo "Test it (should FAIL):  az storage account create -n stwrongregion$RANDOM -g $RG -l eastus"
echo "(\"Allowed locations\" checks resources, not resource groups - that is a separate built-in policy.)"
