// main.bicep → se despliega a nivel de SUSCRIPCIÓN
// Crea el resource group y, con un módulo, "baja" a ese RG para crear el storage.
targetScope = 'subscription'

@description('Nombre del resource group del lab')
param rgName string

@description('Región de los recursos')
param location string = 'eastus2'

@allowed([ 'Standard_LRS', 'Standard_GRS', 'Standard_ZRS' ])
param skuName string = 'Standard_LRS'

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: rgName
  location: location
  tags: { proyecto: 'lab-az400', iac: 'bicep' }
}

module storage './modules/storage.bicep' = {
  name: 'deployStorage'
  scope: rg                       // ← el módulo se despliega DENTRO del RG
  params: {
    location: location
    skuName: skuName
  }
}

output storageName string = storage.outputs.storageName
output storageId string = storage.outputs.storageId
