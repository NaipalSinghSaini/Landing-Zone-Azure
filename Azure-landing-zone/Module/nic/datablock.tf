data "azurerm_subnet" "datablocksubnet" {
    for_each = var.nicvar
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}


data "azurerm_public_ip" "datablockpip" {
  for_each = var.nicvar
  name                = each.value.pipname
  resource_group_name = each.value.resource_group_name
}


# this is to attach public ip to virtual machine 

# nic is basically used to connect to all 