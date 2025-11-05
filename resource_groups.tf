resource "azurerm_resource_group" "data" {
  name     = var.resource_group_data

  location = var.location.name

  tags = merge(
    local.common_tags,
    {
      "resource::name" = var.resource_group_data
    }
  )
}