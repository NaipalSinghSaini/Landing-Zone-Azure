data "azurerm_network_interface" "nicdatablock" {
    for_each = var.nsgvar
  name                = each.value.nicname
  resource_group_name = each.value.resource_group_name
}