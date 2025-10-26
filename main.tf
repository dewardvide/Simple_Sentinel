# 1) Resource Group
resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-sec-rg"
  location = var.location

  tags = {
    ManagedBy = "Terraform"
  }
}

# 2) Log Analytics Workspace (LAW)
resource "azurerm_log_analytics_workspace" "law" {
  name                = "${var.prefix}-law"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = var.workspace_sku
  retention_in_days   = var.retention_days
  
  tags = {
    ManagedBy = "Terraform"
  }
}

# 3) Onboard the LAW to Microsoft Sentinel
#    (This is the official "enable Sentinel" step)
resource "azurerm_sentinel_log_analytics_workspace_onboarding" "sentinel" {
    workspace_id                 = azurerm_log_analytics_workspace.law.id
    customer_managed_key_enabled = false
  }
