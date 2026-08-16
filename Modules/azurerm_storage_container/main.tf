resource "azurerm_storage_container" "cont" {
    for_each = var.conts
  name                  = each.value.name
  storage_account_id    = data.azurerm_storage_account.sta_data[each.key].id
  container_access_type = each.value.container_access_type
}