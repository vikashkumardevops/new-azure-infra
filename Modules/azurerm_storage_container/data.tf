data "azurerm_storage_account" "sta_data" {
    for_each = var.conts
  name                = each.value.storage_name
  resource_group_name = each.value.resource_group_name
}