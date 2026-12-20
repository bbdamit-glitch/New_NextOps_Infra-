terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
    backend "azurerm" {   
      resource_group_name = "nextops-rg"
        storage_account_name = "bankendstorage"                              
    container_name       = "nextstopstate"                               
    key                  = "qatfstate"                
  }              
  }



provider "azurerm" {
  features {}
}