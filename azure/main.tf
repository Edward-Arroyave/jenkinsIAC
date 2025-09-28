terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.45.1"
    }
  }
}


provider "azurerm" {
    features {}
    subscription_id  = var.subscription_id
}

resource "azurerm_resource_group" "jenkins-rg" {
  name     = var.rg_name
  location = "brazilsouth"
}