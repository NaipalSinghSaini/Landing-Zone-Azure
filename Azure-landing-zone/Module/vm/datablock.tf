data "azurerm_network_interface" "nicdata-b" {
    for_each =var.vmvar 
  name                = each.value.nicdataname
  resource_group_name = each.value.resource_group_name
}

# this is to associate keyvault to the code 
# data "azurerm_key_vault" "keyvaultdatablock" {
#   for_each = var.vmvar
#   name                = each.value.keyvaultname
#   resource_group_name = each.value.resource_group_name
# }


# # this is to associate secret  to the code 

# data "azurerm_key_vault_secret" "secretblock-username" {
#   for_each = var.vmvar
#   name         = "username"
#   key_vault_id = data.azurerm_key_vault.keyvaultdatablock[each.key].id
# }

# # this is to associate password of the secret  to the code  
# data "azurerm_key_vault_secret" "secretblock-password" {
#    for_each = var.vmvar
#   name         = "password"
#   key_vault_id = data.azurerm_key_vault.keyvaultdatablock[each.key].id
# }


