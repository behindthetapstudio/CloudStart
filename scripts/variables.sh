#!/usr/bin/env bash
# Shared settings for every CloudStart script.
# Usage: source ./scripts/variables.sh   (run from the repo root, in Azure Cloud Shell or a terminal with Azure CLI)

export LOCATION="centralindia"                 # pick the region closest to you; keep it the same everywhere
export RG="rg-cloudstart-dev"                  # ONE resource group = one-command cleanup
export PLAN="plan-cloudstart-dev"
export TAGS="project=cloudstart env=dev owner=behindthetap"

# Web app names are global (they become <name>.azurewebsites.net), so they must be unique.
# We add the first 8 characters of YOUR subscription ID, so it's unique for every viewer - nothing to edit.
# (Same rule as infra/main.bicep, so CLI and Bicep deployments use the same name.)
SUB_SHORT=$(az account show --query id -o tsv | cut -c1-8)
export APP="cloudstart-notes-${SUB_SHORT}"

echo "Location: $LOCATION | Resource group: $RG | App: $APP"
