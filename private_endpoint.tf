resource "azurerm_private_endpoint" "cosmosdb" {
  for_each = var.cosmosdb != null ? {
    for db in var.cosmosdb : db.name => db if !var.demo
  } : {}

  name                          = "pep-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
  resource_group_name           = var.network_info.network_rg
  location                      = var.location.name
  subnet_id                     = data.azurerm_subnet.data_subnet.id
  custom_network_interface_name = "nic-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"

  private_service_connection {
    name                           = "pep-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
    private_connection_resource_id = azurerm_cosmosdb_account.cosmos_db[each.value.name].id
    subresource_names              = ["Sql"]
    is_manual_connection           = false
  }

  tags = merge(
    local.common_tags,
    {
      "resource::name"        = "pep-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
      "application::name"     = var.development_app
      "business::criticality" = each.value.criticality
      "cost::center"          = each.value.cost_center
    }
  )
}

resource "azurerm_private_endpoint" "storage_account" {
  for_each = var.storage_account != null ? {
    for storage in var.storage_account : storage.name => storage if !var.demo
  } : {}

  name                          = "pep-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
  resource_group_name           = var.network_info.network_rg
  location                      = var.location.name
  subnet_id                     = data.azurerm_subnet.data_subnet.id
  custom_network_interface_name = "nic-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"

  private_service_connection {
    name                           = "pep-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
    private_connection_resource_id = azurerm_storage_account.storage_account[each.value.name].id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }

  tags = merge(
    local.common_tags,
    {
      "resource::name"        = "pep-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
      "application::name"     = var.development_app
      "business::criticality" = each.value.criticality
      "cost::center"          = each.value.cost_center
    }
  )
}
