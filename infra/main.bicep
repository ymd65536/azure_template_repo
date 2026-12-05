@description('Primary Azure region. Defaults to the resource group region.')
param location string = resourceGroup().location

@description('Set to true only when the Blob Storage sample is needed.')
param deployBlobStorage bool = false

@description('Globally unique, lowercase Storage Account name.')
@minLength(3)
@maxLength(24)
param storageAccountName string = 'st${uniqueString(resourceGroup().id)}'

@description('Private Blob container used by the sample.')
@minLength(3)
@maxLength(63)
param blobContainerName string = 'samples'

@description('Storage Account SKU.')
@allowed([
  'Standard_LRS'
  'Standard_ZRS'
])
param storageSkuName string = 'Standard_LRS'

@description('Tags applied to resources.')
param tags object = {
  project: 'azure-poc-template'
  managedBy: 'bicep'
}

module blobStorage './modules/blob-storage/main.bicep' = if (deployBlobStorage) {
  name: 'blob-storage'
  params: {
    name: storageAccountName
    location: location
    skuName: storageSkuName
    containerName: blobContainerName
    tags: tags
  }
}

@description('Set this endpoint in AZURE_STORAGE_BLOB_ENDPOINT when Blob Storage is enabled.')
output AZURE_STORAGE_BLOB_ENDPOINT string = deployBlobStorage
  ? 'https://${storageAccountName}.blob.core.windows.net'
  : ''

@description('Set this container name in AZURE_STORAGE_BLOB_CONTAINER when Blob Storage is enabled.')
output AZURE_STORAGE_BLOB_CONTAINER string = deployBlobStorage ? blobContainerName : ''
