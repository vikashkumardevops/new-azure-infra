resource "azurerm_public_ip" "pip" {
  for_each = var.pips
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
  tags = each.value.tags
}

resource "azurerm_public_ip" "pips" {
  for_each = var.pips_new
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
}