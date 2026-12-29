terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "gmrg"
    storage_account_name = "gmsg4"
    container_name       = "gmsc"
    key                  = "test.tfstate"
  }
}

provider "azurerm" {
  features {}
}
