resource "azurerm_public_ip" "pipblock" {
    for_each = var.pipvar
  name                = each.value.name
  sku                 = each.value.sku
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = each.value.allocation_method
}