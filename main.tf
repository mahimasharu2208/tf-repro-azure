terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      # IMPORTANT: start with customer's version
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "repro" {
  name     = "rg-identity-repro-mahima"
  location = "West Europe"
}

resource "azurerm_service_plan" "repro" {
  name                = "asp-identity-repro-mahima"
  location            = azurerm_resource_group.repro.location
  resource_group_name = azurerm_resource_group.repro.name
  os_type             = "Linux"
  sku_name            = "F1"
}
