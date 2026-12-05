terraform {
  backend "azurerm" {
    resource_group_name  = "rg-northstar-tfstate-cac-001"
    storage_account_name = "stns56d5dfbc90d647a8"
    container_name       = "tfstate"
    key                  = "northstar-migration.dev.tfstate"

    use_azuread_auth = true
    use_cli          = true
  }
}
