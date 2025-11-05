resource "azurerm_cosmosdb_account" "cosmos_db" {
  for_each = var.cosmosdb != null ? {
    for db in var.cosmosdb : db.name => db if !var.demo
  } : {}

  name                = "cosmos-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
  resource_group_name = azurerm_resource_group.data.name
  location            = var.location.name
  create_mode         = length(each.value.restore) != 0 ? "Restore" : null
  offer_type          = each.value.offer_type
  kind                = each.value.kind

  free_tier_enabled                     = each.value.free_tier_enabled
  analytical_storage_enabled            = each.value.analytical_storage_enabled
  automatic_failover_enabled            = each.value.automatic_failover_enabled
  public_network_access_enabled         = each.value.public_network_access_enabled
  ip_range_filter                       = each.value.ip_range_filter
  is_virtual_network_filter_enabled     = each.value.is_virtual_network_filter_enabled
  access_key_metadata_writes_enabled    = each.value.access_key_metadata_writes_enabled
  network_acl_bypass_for_azure_services = each.value.network_acl_bypass_for_azure_services
  network_acl_bypass_ids                = each.value.network_acl_bypass_ids
  local_authentication_disabled         = each.value.local_authentication_disabled

  capacity {
    total_throughput_limit = each.value.total_throughput_limit
  }

  dynamic "geo_location" {
    for_each = each.value.geo_location
    content {
      location          = geo_location.value.location
      failover_priority = geo_location.value.failover_priority
      zone_redundant    = geo_location.value.zone_redundant
    }
  }

  dynamic "virtual_network_rule" {
    for_each = each.value.virtual_network_rule
    content {
      id                                   = "/subscriptions/${var.ARM_SUBSCRIPTION_ID}/resourceGroups/${var.network_info.network_rg}/providers/Microsoft.Network/virtualNetworks/${var.network_info.vnet}/subnets/${virtual_network_rule.value.id}"
      ignore_missing_vnet_service_endpoint = virtual_network_rule.value.ignore_missing_vnet_service_endpoint
    }
  }

  dynamic "consistency_policy" {
    for_each = each.value.consistency_policy
    content {
      consistency_level       = consistency_policy.value.consistency_level
      max_interval_in_seconds = consistency_policy.value.max_interval_in_seconds
      max_staleness_prefix    = consistency_policy.value.max_staleness_prefix
    }
  }

  backup {
    type                = each.value.backup.type
    interval_in_minutes = each.value.backup.interval_in_minutes
    retention_in_hours  = each.value.backup.retention_in_hours
    storage_redundancy  = each.value.backup.storage_redundancy
  }

  dynamic "restore" {
    for_each = each.value.restore
    content {
      source_cosmosdb_account_id = restore.value.source_cosmosdb_account_id
      restore_timestamp_in_utc   = restore.value.restore_timestamp_in_utc
      dynamic "database" {
        for_each = restore.value.database
        content {
          name             = database.value.name
          collection_names = database.value.collection_names
        }
      }
    }
  }

  tags = merge(
    local.common_tags,
    {
      "resource::name"        = "cosmos-${each.value.org}-${each.value.name}-${local.env_region}-${each.value.instance}"
      "application::name"     = var.development_app
      "business::criticality" = each.value.criticality
      "cost::center"          = each.value.cost_center
    }
  )
}
