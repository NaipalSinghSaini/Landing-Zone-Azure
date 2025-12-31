resource "azurerm_bastion_host" "bastionblock" {
    for_each = var.bastionvar
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = data.azurerm_subnet.datablocksubnetbastion[each.key].id
    public_ip_address_id = data.azurerm_public_ip.datablockpipbastion[each.key].id
  }
}