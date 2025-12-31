rgvar = {
  rg1 = {
    name     = "rg123"
    location = "Central India"
  }
}

vnetvar = {
  vnet1 = {
    name                = "vnet123"
    address_space       = ["10.0.0.0/16"]
    resource_group_name = "rg123"
    location            = "Central India"
  }
}

subvar = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg123"
    virtual_network_name = "vnet123"
    address_prefixes     = ["10.0.1.0/24"]

  }
  # subnet2 = {
  #   name                 = "AzureBastionSubnet"
  #   resource_group_name  = "rg123"
  #   virtual_network_name = "vnet123"
  #   address_prefixes     = ["10.0.0.0/26"]
  # }
  subnet3 = {
    name                 = "backend-subnet"
    resource_group_name  = "rg123"
    virtual_network_name = "vnet123"
    address_prefixes     = ["10.0.2.0/26"]
  }
}


nicvar = {
  nic1 = {
    name                = "frontend-nic"
    location            = "Central India"
    resource_group_name = "rg123"

    # attaching values as these were added to the data block 
    subnet_name          = "frontend-subnet"
    virtual_network_name = "vnet123"
    pipname              = "frontend-pip"

  }
  nic2 = {
    name                = "backend-nic"
    location            = "Central India"
    resource_group_name = "rg123"

    # attaching values as these were added to the data block 
    subnet_name          = "backend-subnet"
    virtual_network_name = "vnet123"
    pipname              = "backend-pip"

  }
}

pipvar = {
  pip1 = {
    name                = "frontend-pip"
    sku                 = "Standard"
    location            = "Central India"
    resource_group_name = "rg123"
    allocation_method   = "Static"
  }

  pip2 = {
    name                = "backend-pip"
    sku                 = "Standard"
    location            = "Central India"
    resource_group_name = "rg123"
    allocation_method   = "Static"
  }
}

nsgvar = {
  nsg1 = {
    name                = "frontend-nsg"
    location            = "Central India"
    resource_group_name = "rg123"
    nicname             = "frontend-nic"
  }
  nsg2 = {
    name                = "backend-nsg"
    location            = "Central India"
    resource_group_name = "rg123"
    nicname             = "backend-nic"
  }

}

# bastionvar = {
#   bastion1 = {
#     name                = "bastion123"
#     location            = "Central India"
#     resource_group_name = "rg123"
#     // using values for data block 
#     subnet_name          = "AzureBastionSubnet"
#     virtual_network_name = "vnet123"
#     pipname              = "pip321"

#   }
# }


vmvar = {
  vm1 = {
    name                = "frontend-vm"
    resource_group_name = "rg123"
    location            = "Central India"
    size                = "Standard_D2ls_v5"
    admin_username      = "adminuser"
    nicdataname         = "frontend-nic"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts"
    version             = "latest"


  }
  vm2 = {
    name                = "backend-vm"
    resource_group_name = "rg123"
    location            = "Central India"
    size                = "Standard_D2ls_v5"
    admin_username      = "adminuser"
    nicdataname         = "backend-nic"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-focal"
    sku                 = "20_04-lts"
    version             = "latest"

  }
}

# keyvar = {
#   key1 = {
#     name                        = "keyvaultyyyy123"
#     location                    = "Central India"
#     resource_group_name         = "rg123"
#     enabled_for_disk_encryption = true
#     tenant_id = "f00fdd2c-9e1f-4dae-8c8c-069920d77fa6"
#     purge_protection_enabled    = false

#     sku_name = "standard"


#   }
# }
sql = {
  sql1 = {
    name                         = "mysql321"
    resource_group_name          = "rg123"
    location                     = "Central India"
    version                      = "12.0"
    administrator_login          = "Arush"
    administrator_login_password = "Pihu@!987654321#"
    dbname                       = "mydb"
    collation                    = "SQL_Latin1_General_CP1_CI_AS"
    license_type                 = "LicenseIncluded"
    max_size_gb                  = 2
    sku_name                     = "S0"
    enclave_type                 = "VBS"
  }
}