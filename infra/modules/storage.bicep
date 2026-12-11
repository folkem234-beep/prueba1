// modules/storage.bicep → scope por defecto: resourceGroup
param location string = resourceGroup().location

@allowed([ 'Standard_LRS', 'Standard_GRS', 'Standard_ZRS' ])
param skuName string = 'Standard_LRS'

// uniqueString() es determinista: mismo RG → mismo nombre en cada despliegue
// 'stlab' (5) + 13 caracteres = 18 → dentro del límite de 24
var storageName = 'stlab${uniqueString(resourceGroup().id)}'

resource st 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  tags: { proyecto: 'lab-az400' }
  sku: { name: skuName }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: false
  }
}

output storageName string = st.name
output storageId string = st.id
