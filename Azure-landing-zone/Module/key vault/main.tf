# data "azurerm_client_config" "current" {}


resource "azurerm_key_vault" "keyvaultblock" {
  for_each = var.keyvar
  name                        = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  enabled_for_disk_encryption = each.value.enabled_for_disk_encryption
  tenant_id                   = each.value.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = each.value.purge_protection_enabled

  sku_name = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get","List","Set","Recover","Delete","Restore","Purge","Backup"
     # This is used to align all permissions together.
# Although the resource code/directory currently has only GET permission.
    ]

    secret_permissions = [
      "Get","List","Set","Recover","Delete","Restore","Purge","Backup"
    ]

    storage_permissions = [
     "Get","List","Set","Recover","Delete","Restore","Purge","Backup"
    
    ]
  }
}