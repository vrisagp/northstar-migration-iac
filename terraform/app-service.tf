
# Northstar Cloud Services
# Project 3 - Task 6: Azure App Service Migration

data "azurerm_client_config" "current" {}

locals {
  northstar_app_name = "app-northstar-mig-${substr(replace(data.azurerm_client_config.current.subscription_id, "-", ""), 0, 12)}"
}

# Free Linux App Service Plan
resource "azurerm_service_plan" "migration" {
  name                = "asp-northstar-migration-cac-001"
  location            = azurerm_resource_group.migration.location
  resource_group_name = azurerm_resource_group.migration.name

  os_type  = "Linux"
  sku_name = "F1"

  tags = azurerm_resource_group.migration.tags
}

# Northstar Operations Portal
resource "azurerm_linux_web_app" "migration" {
  name                = local.northstar_app_name
  location            = azurerm_resource_group.migration.location
  resource_group_name = azurerm_resource_group.migration.name
  service_plan_id     = azurerm_service_plan.migration.id

  https_only                    = true
  public_network_access_enabled = true

  site_config {
    always_on           = false
    minimum_tls_version = "1.2"

    application_stack {
      docker_image_name   = "vrisagp/northstar-web:sha-e54655d3031f8da95d038c050e23a29dabac13af"
      docker_registry_url = "https://ghcr.io"
    }
  }

  app_settings = {
    WEBSITES_PORT                       = "80"
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "false"
  }

  tags = azurerm_resource_group.migration.tags
}

output "northstar_web_url" {
  description = "HTTPS URL of the migrated Northstar application"
  value       = "https://${azurerm_linux_web_app.migration.default_hostname}"
}

output "northstar_app_name" {
  description = "Azure App Service application name"
  value       = azurerm_linux_web_app.migration.name
}
