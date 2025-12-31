terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "2eaef62d-ff7b-4d6f-8074-7197b552031e"
}