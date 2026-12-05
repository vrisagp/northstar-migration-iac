terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "migration" {
  name     = "rg-northstar-migration-cac-001"
  location = "canadacentral"

  tags = {
    Environment = "Development"
    Owner       = "CloudLab"
    Project     = "NorthstarCloud"
    Workload    = "Migration"
  }
}
