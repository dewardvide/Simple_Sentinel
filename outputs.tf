output "resource_group" { value = azurerm_resource_group.rg.name }
output "workspace_id"   { value = azurerm_log_analytics_workspace.law.id }
output "sentinel_onboarded" { value = azurerm_sentinel_log_analytics_workspace_onboarding.sentinel.id }
