@description('Globally unique, lowercase Storage Account name.')
@minLength(3)
@maxLength(24)
param name string

@description('Azure region for the Storage Account.')
param location string

@description('Storage Account SKU.')
@allowed([
  'Standard_LRS'
  'Standard_ZRS'
])
param skuName string

@description('Private container name.')
@minLength(3)
@maxLength(63)
param containerName string

@description('Tags applied to the Storage Account.')
param tags object

module storageAccount 'br/public:avm/res/storage/storage-account:0.33.3' = {
  name: 'storage-account'
  params: {
    name: name
    location: location
    kind: 'StorageV2'
    skuName: skuName
    accessTier: 'Hot'
    allowBlobPublicAccess: false
    allowSharedKeyAccess: false
    defaultToOAuthAuthentication: true
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    publicNetworkAccess: 'Enabled'
    networkAcls: {
      defaultAction: 'Allow'
    }
    blobServices: {
      containers: [
        {
          name: containerName
          publicAccess: 'None'
        }
      ]
    }
    tags: tags
    enableTelemetry: false
  }
}
