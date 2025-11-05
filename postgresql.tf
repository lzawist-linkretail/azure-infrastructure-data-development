resource "azurerm_postgresql_flexible_server" "psql_server" {
  for_each = var.psql_server != null ? {
    for db in var.psql_server : db.name => db
  } : {}

  create_mode                   = each.value.create_mode
  name                          = "psql-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
  resource_group_name           = azurerm_resource_group.data.name
  location                      = var.location.name
  version                       = each.value.version
  public_network_access_enabled = each.value.public_access
  delegated_subnet_id           = data.azurerm_subnet.psql_subnet.id
  private_dns_zone_id           = data.azurerm_private_dns_zone.psql.id
  administrator_login           = each.value.login
  administrator_password        = random_password.psql_server[each.value.name].result
  zone                          = each.value.zone
  storage_mb                    = each.value.storage
  sku_name                      = each.value.sku

  authentication {
    active_directory_auth_enabled = each.value.aad_auth
    tenant_id                     = each.value.aad_auth ? var.ARM_TENANT_ID : null
    password_auth_enabled         = each.value.pwd_auth
  }

  backup_retention_days        = each.value.backup_retention
  geo_redundant_backup_enabled = each.value.geo_backup

  maintenance_window {
    day_of_week  = each.value.maintenance_window.day_of_week
    start_hour   = each.value.maintenance_window.start_hour
    start_minute = each.value.maintenance_window.start_minute
  }

  tags = merge(
    local.common_tags,
    {
      "resource::name"        = "psql-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
      "application::name"     = var.development_app
      "business::criticality" = each.value.criticality
      "cost::center"          = each.value.cost_center
    }
  )
}

resource "azurerm_postgresql_flexible_server_database" "psql_server" {
  for_each = {
    for db in var.psql_server : db.name => db
  }

  name      = each.value.db_name
  server_id = azurerm_postgresql_flexible_server.psql_server[each.value.name].id
  collation = each.value.db_collation
  charset   = each.value.db_charset
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "azure_services" {
  for_each = {
    for db in var.psql_server : db.name => db
  }

  name             = "afw-rule-azure-services"
  server_id        = azurerm_postgresql_flexible_server.psql_server[each.value.name].id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
