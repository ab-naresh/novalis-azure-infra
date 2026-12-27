terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "novalis-tfstate-rg"
    storage_account_name = "novalistfstate99"
    container_name       = "tfstate"
    key                  = "novalis.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
