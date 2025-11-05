provider "azurerm" {
  tenant_id       = var.ARM_TENANT_ID
  subscription_id = var.ARM_SUBSCRIPTION_ID
  client_id       = var.ARM_CLIENT_ID
  client_secret   = var.ARM_CLIENT_SECRET
  features {}
}

provider "azuread" {
  client_id     = var.ARM_CLIENT_ID
  client_secret = var.ARM_CLIENT_SECRET
  tenant_id     = var.ARM_TENANT_ID
}

provider "random" {}

provider "tfe" {
  token = var.TFE_TOKEN
}
