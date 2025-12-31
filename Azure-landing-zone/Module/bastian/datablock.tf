data "azurerm_subnet" "datablocksubnetbastion" {
    for_each = var.bastionvar
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}


data "azurerm_public_ip" "datablockpipbastion" {
  for_each = var.bastionvar
  name                = each.value.pipname
  resource_group_name = each.value.resource_group_name
}


# This is used to attach a public IP to the virtual machine.
# The NIC is used to connect the VM to all required network resources.