resource "azurerm_resource_group" "rgm" {
  for_each = var.rgs

  name     = each.key
  location = each.value
}

resource "azurerm_storage_account" "strg" {
  for_each = var.strg

  name                     = each.value.name
  resource_group_name      = azurerm_resource_group.rgm[each.value.resource_group_name].name
  location                 = azurerm_resource_group.rgm[each.value.resource_group_name].location
  account_tier             = each.value.at
  account_replication_type = each.value.art
}