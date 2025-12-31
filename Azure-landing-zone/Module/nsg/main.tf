
resource "azurerm_network_security_group" "nsgblock" {
for_each = var.nsgvar
  name                =each.value.name
  location            =each.value.location
  resource_group_name =each.value.resource_group_name
  
  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }


}


resource "azurerm_network_interface_security_group_association" "mySecGroupAssociation1" {
    for_each = var.nsgvar
    network_interface_id      = data.azurerm_network_interface.nicdatablock[each.key].id
    network_security_group_id = azurerm_network_security_group.nsgblock[each.key].id

    # Use data where an explicit value is required.
# Since the value on line 27 is generated implicitly, it is attached directly.


}