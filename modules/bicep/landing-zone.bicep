targetScope = 'subscription'

@allowed([
  'dev'
  'uat'
  'prod'
])
@description('Target deployment environment')
param environment string = 'dev'

@description('Azure region for landing zone resources')
param location string = 'eastus'

@description('Virtual network address prefix')
param vnetAddressPrefix string = '10.10.0.0/16'

@description('Workload subnet address prefix')
param subnetAddressPrefix string = '10.10.1.0/24'

@description('Allowed SSH source CIDR (restrict in production)')
param allowedSshCidr string = '10.0.0.0/8'

var rgName = 'rg-${environment}-landingzone'
var vnetName = 'vnet-${environment}-spoke'
var nsgName = 'nsg-${environment}-workload'

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: rgName
  location: location
  tags: {
    environment: environment
    managedBy: 'bicep'
  }
}

module network 'network-baseline.bicep' = {
  name: 'deploy-network-${environment}'
  scope: rg
  params: {
    location: location
    vnetName: vnetName
    nsgName: nsgName
    vnetAddressPrefix: vnetAddressPrefix
    subnetAddressPrefix: subnetAddressPrefix
    allowedSshCidr: allowedSshCidr
  }
}

output resourceGroupName string = rg.name
output virtualNetworkId string = network.outputs.vnetId
