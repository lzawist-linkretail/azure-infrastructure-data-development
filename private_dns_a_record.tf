resource "azurerm_private_dns_a_record" "cosmosdb" {
  for_each = var.cosmosdb != null ? {
    for db in var.cosmosdb : db.name => db if !var.demo
  } : {}

  name                = "${each.value.org}-${each.value.name}"
  zone_name           = "${var.env}.cosmosdb.linkretail.com"
  resource_group_name = var.network_info.network_rg
  ttl                 = 300
  records = [
    azurerm_private_endpoint.cosmosdb[each.value.name].private_service_connection[0].private_ip_address
  ]
}

resource "azurerm_private_dns_a_record" "storage_account" {
  for_each = var.storage_account != null ? {
    for storage in var.storage_account : storage.name => storage if !var.demo
  } : {}

  name                = "${each.value.org}-${each.value.name}"
  zone_name           = "${var.env}.storage.linkretail.com"
  resource_group_name = var.network_info.network_rg
  ttl                 = 300
  records = [
    azurerm_private_endpoint.storage_account[each.value.name].private_service_connection[0].private_ip_address
  ]
}
