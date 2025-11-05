# data "azurerm_resource_group" "data_rg" {
#   name = var.data_rg
# }

data "azurerm_resource_group" "storage_rg" {
  name = var.storage_rg
}

data "azurerm_subnet" "data_subnet" {
  name                 = var.network_info.data_subnet
  virtual_network_name = var.network_info.vnet
  resource_group_name  = var.network_info.network_rg
}

data "azurerm_subnet" "psql_subnet" {
  name                 = var.network_info.psql_subnet
  virtual_network_name = var.network_info.vnet
  resource_group_name  = var.network_info.network_rg
}

data "azurerm_private_dns_zone" "psql" {
  name                = "${var.env}.postgres.database.azure.com"
  resource_group_name = var.network_info.network_rg
}
