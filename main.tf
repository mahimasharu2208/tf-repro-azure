terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100" # adjust if customer uses different
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "repro" {
  name     = "rg-tfc-repro-test-mahima"
  location = "East US" 
}
