# Azure Cloud Foundation

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.5.0-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Bicep](https://img.shields.io/badge/Azure_Bicep-IaC-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://learn.microsoft.com/azure/azure-resource-manager/bicep/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-Landing_Zone-0089D6?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge)](./LICENSE)

Enterprise Azure Landing Zone built with modular **Terraform** (`for_each` nested maps and `data` source dependency resolution) and **Azure Bicep** across isolated `dev`, `uat`, and `prod` environments.

## Architecture Overview

```mermaid
flowchart TB
    SUB["Azure Subscription"] --> RG["Resource Group Module"]
    RG --> VNET["Virtual Network Module"]
    RG --> PIP["Public IP Module (Standard Static)"]
    RG --> NSG["NSG Module (SSH 22 and HTTP 80)"]
    VNET --> SNET["Subnet Module"]
    SNET --> NIC["Network Interface"]
    PIP --> NIC
    NSG --> ASSOC["NIC-NSG Association"]
    NIC --> ASSOC
    ASSOC --> VM["Linux Virtual Machine"]
```

## Repository Structure

```text
azure-cloud-foundation/
├── modules/
│   ├── azurerm_resource_group/
│   ├── azurerm_virtual_network/
│   ├── azurerm_subnet/
│   ├── azurerm_public_ip/
│   ├── azurerm_network_security_group/
│   ├── azurerm_virtual_machine/
│   └── bicep/
│       ├── landing-zone.bicep
│       └── network-baseline.bicep
├── environments/
│   ├── dev/
│   ├── uat/
│   └── prod/
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```powershell
# 1. Authenticate to Azure
az login

# 2. Navigate to target environment
cd environments/dev

# 3. Create local tfvars from sanitized example (never commit real .tfvars)
Copy-Item terraform.tfvars.example terraform.tfvars

# 4. Initialize, validate, plan, and apply
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

### Deploy Bicep Landing Zone Baseline

```powershell
az deployment sub create `
  --location eastus `
  --template-file modules/bicep/landing-zone.bicep `
  --parameters environment=dev location=eastus
```
