# Simple Sentinel (Azure) — Terraform Templates

_A bare metal sentinel deployment template for your testing needs_

Short Terraform setup to deploy:
- Resource Group
- Log Analytics Workspace (LAW)
- Microsoft Sentinel onboarding on the LAW

## Prerequisites
- Terraform >= 1.6
- Azure subscription and permissions to create resource groups and Log Analytics workspaces
- Azure CLI authenticated (`az login`) or a Service Principal configured

## What this deploys
- azurerm_resource_group
- azurerm_log_analytics_workspace
- azurerm_sentinel_log_analytics_workspace_onboarding

## Variables
Defaults are in `variables.tf`.
- `subscription_id` (string): Azure subscription ID. Override the placeholder.
- `location` (string): Azure region. Default: `northeurope`.
- `prefix` (string): Name prefix for resources. Default: `dev-sentinel`.
- `workspace_sku` (string): LAW SKU. Default: `PerGB2018`.
- `retention_days` (number): LAW data retention days. Default: `30`.

## Quick start
1) Authenticate to Azure and select subscription
```bash
az login
az account set --subscription <your-subscription-id>
```

2) Provide variables (choose one)
- Option A: Create a `terraform.tfvars` file (gitignored):
```hcl
subscription_id = "00000000-0000-0000-0000-000000000000"
# Optional overrides
# location       = "northeurope"
# prefix         = "dev-sentinel"
# workspace_sku  = "PerGB2018"
# retention_days = 30
```

- Option B: Pass on the CLI:
```bash
terraform plan -var 'subscription_id=00000000-0000-0000-0000-000000000000'
```

3) Initialize, plan, and apply
```bash
terraform init
terraform plan    # or: terraform plan -var 'subscription_id=...'
terraform apply   # review and confirm
```

## Outputs
- `resource_group`: Name of the created Resource Group
- `workspace_id`: ID of the Log Analytics Workspace
- `sentinel_onboarded`: Onboarding resource ID (Sentinel enabled)

## Destroy
To remove all resources created by this template:
```bash
terraform destroy
```

## Notes
- State and local files are ignored via `.gitignore` (state should never be committed).
- Consider a remote backend (e.g., Azure Storage) for shared state in teams.
- Azure resources may incur costs; destroy when not in use.
