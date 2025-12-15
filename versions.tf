terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.56.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "3.0.2"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.6.3"
    }
    tfe = {
      source  = "hashicorp/tfe"
      version = "0.59.0"
    }
  }

  required_version = "~> 1.9.0"
}
