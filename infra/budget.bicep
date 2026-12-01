// Episode 2 - the safety net, as code.
// A monthly subscription budget that emails you at 50%, 90% and 100% (forecasted) of the amount.
// Deploy:  az deployment sub create --location centralindia --template-file infra/budget.bicep --parameters contactEmail=you@example.com
targetScope = 'subscription'

@description('Budget amount in your billing currency (INR for most Indian accounts).')
param amount int = 100

@description('Who gets the alert emails.')
param contactEmail string

@description('Budgets must start on the first day of a month.')
param startDate string = utcNow('yyyy-MM-01')

resource budget 'Microsoft.Consumption/budgets@2023-05-01' = {
  name: 'budget-learning-monthly'
  properties: {
    category: 'Cost'
    amount: amount
    timeGrain: 'Monthly'
    timePeriod: {
      startDate: startDate
    }
    notifications: {
      actual50: {
        enabled: true
        operator: 'GreaterThanOrEqualTo'
        threshold: 50
        thresholdType: 'Actual'
        contactEmails: [ contactEmail ]
      }
      actual90: {
        enabled: true
        operator: 'GreaterThanOrEqualTo'
        threshold: 90
        thresholdType: 'Actual'
        contactEmails: [ contactEmail ]
      }
      forecast100: {
        enabled: true
        operator: 'GreaterThanOrEqualTo'
        threshold: 100
        thresholdType: 'Forecasted'
        contactEmails: [ contactEmail ]
      }
    }
  }
}
