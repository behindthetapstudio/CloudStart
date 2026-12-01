// Episode 6 - the whole CloudStart environment as code.
// Deploy:  az deployment group create -g rg-cloudstart-dev -f infra/main.bicep -p infra/main.bicepparam
// Everything here is on a free tier (App Service F1, Log Analytics / App Insights free monthly data).

@description('Region for all resources. Defaults to the resource group region.')
param location string = resourceGroup().location

@description('Globally unique web app name -> https://<appName>.azurewebsites.net. Defaults to a name made unique by your subscription ID.')
param appName string = 'cloudstart-notes-${substring(subscription().subscriptionId, 0, 8)}'

@description('Shown by /api/info so you can see which deployment is live.')
param appVersion string = 'ep06-bicep'

var tags = {
  project: 'cloudstart'
  env: 'dev'
  owner: 'behindthetap'
}

// Logs and telemetry store (first 5 GB/month of ingestion is free)
resource logs 'Microsoft.OperationalInsights/workspaces@2023-09-01' = {
  name: 'log-${appName}'
  location: location
  tags: tags
  properties: {
    sku: { name: 'PerGB2018' }
    retentionInDays: 30
  }
}

// Application Insights: requests, errors, response times for the Notes API
resource appInsights 'Microsoft.Insights/components@2020-02-02' = {
  name: 'appi-${appName}'
  location: location
  kind: 'web'
  tags: tags
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logs.id
  }
}

// The "server": Linux App Service plan on the FREE tier
resource plan 'Microsoft.Web/serverfarms@2024-04-01' = {
  name: 'plan-${appName}'
  location: location
  tags: tags
  kind: 'linux'
  sku: {
    name: 'F1'
    tier: 'Free'
  }
  properties: {
    reserved: true // required for Linux plans
  }
}

// The web app running the Notes API on .NET 10
resource site 'Microsoft.Web/sites@2024-04-01' = {
  name: appName
  location: location
  tags: tags
  identity: {
    type: 'SystemAssigned' // a managed identity - we'll use these a lot from ShopSwift onwards
  }
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'DOTNETCORE|10.0'
      alwaysOn: false // not available on F1
      ftpsState: 'Disabled'
      minTlsVersion: '1.2'
      appSettings: [
        { name: 'ConnectionStrings__Notes', value: 'Data Source=/home/data/notes.db' }
        { name: 'APP_VERSION', value: appVersion }
        { name: 'APPLICATIONINSIGHTS_CONNECTION_STRING', value: appInsights.properties.ConnectionString }
        { name: 'ApplicationInsightsAgent_EXTENSION_VERSION', value: '~3' }
      ]
    }
  }
}

output webAppName string = site.name
output url string = 'https://${site.properties.defaultHostName}'
