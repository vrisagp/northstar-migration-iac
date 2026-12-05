
resource "azurerm_container_app_environment" "migration" {
  name                = "cae-northstar-migration-cac-001"
  location            = azurerm_resource_group.migration.location
  resource_group_name = azurerm_resource_group.migration.name

  logs_destination = "azure-monitor"

  tags = azurerm_resource_group.migration.tags
}

resource "azurerm_container_app" "migration" {
  name                         = "ca-northstar-web"
  resource_group_name          = azurerm_resource_group.migration.name
  container_app_environment_id = azurerm_container_app_environment.migration.id
  revision_mode                = "Single"

  template {
    min_replicas = 0
    max_replicas = 1

    container {
      name   = "northstar-web"
      image  = "ghcr.io/vrisagp/northstar-web:sha-e54655d3031f8da95d038c050e23a29dabac13af"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }

  ingress {
    external_enabled = true
    target_port      = 80
    transport        = "auto"

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  tags = azurerm_resource_group.migration.tags
}

output "northstar_container_url" {
  description = "Public URL for Northstar Operations Portal"
  value       = "https://${azurerm_container_app.migration.latest_revision_fqdn}"
}
