terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0" #always provide the proiver version to avoid breaking changes in the future
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}