resource "azurerm_storage_account" "storage_account" {
  for_each = var.storage_account != null ? {
    for storage in var.storage_account : storage.name => storage if !var.demo
  } : {}

  name                = "st${each.value.name}${var.env}${var.location.short_name}${each.value.instance}"
  resource_group_name = data.azurerm_resource_group.storage_rg.name
  location            = var.location.name

  account_kind                      = each.value.account_kind
  account_tier                      = each.value.account_tier
  account_replication_type          = each.value.account_replication_type
  cross_tenant_replication_enabled  = each.value.cross_tenant_replication_enabled
  access_tier                       = each.value.access_tier
  https_traffic_only_enabled        = each.value.https_traffic_only_enabled
  min_tls_version                   = each.value.min_tls_version
  allow_nested_items_to_be_public   = each.value.allow_nested_items_to_be_public
  shared_access_key_enabled         = each.value.shared_access_key_enabled
  public_network_access_enabled     = each.value.public_network_access_enabled
  default_to_oauth_authentication   = each.value.default_to_oauth_authentication
  is_hns_enabled                    = each.value.is_hns_enabled
  nfsv3_enabled                     = each.value.nfsv3_enabled
  large_file_share_enabled          = each.value.large_file_share_enabled
  infrastructure_encryption_enabled = each.value.infrastructure_encryption_enabled
  allowed_copy_scope                = each.value.allowed_copy_scope
  sftp_enabled                      = each.value.sftp_enabled

  tags = merge(
    local.common_tags,
    {
      "resource::name"        = "st${each.value.name}${var.env}${var.location.short_name}${each.value.instance}"
      "application::name"     = var.development_app
      "business::criticality" = each.value.criticality
      "cost::center"          = each.value.cost_center
    }
  )
}
