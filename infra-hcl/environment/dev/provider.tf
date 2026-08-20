terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.1"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "0db0f508-78bb-4443-8fff-faced3caa6ae"
}