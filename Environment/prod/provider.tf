terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
    backend "azurerm" {   
      resource_group_name = "vm-rg"
        storage_account_name = "newamitstg"                              
    container_name       = "amitstatefile"                               
    key                  = "prod.terraform.tfstate"                
  }
}


provider "azurerm" {
  features {}
}