resource "azurerm_linux_virtual_machine" "vmblock" {
  for_each = var.vmvar
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
   admin_password = "Password@12345"
   disable_password_authentication = false
  network_interface_ids = [
    data.azurerm_network_interface.nicdata-b[each.key].id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}