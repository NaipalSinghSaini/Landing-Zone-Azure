module "rg" {
  source = "../../Module/rg"
  rgvar  = var.rgvar


}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../Module/vnet"
  vnetvar    = var.vnetvar

}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../../Module/subnet"
  subvar     = var.subvar

}
module "nsg" {
  depends_on = [module.nic]
  source     = "../../Module/nsg"
  nsgvar     = var.nsgvar

}
module "pip" {
  depends_on = [module.rg]
  source     = "../../Module/pip"
  pipvar     = var.pipvar

}

module "nic" {
  depends_on = [module.subnet, module.pip]
  source     = "../../Module/nic"
  nicvar     = var.nicvar

}

module "vm" {
  depends_on = [module.nic]
  source     = "../../Module/vm"
  vmvar      = var.vmvar

}

# module "bastion" {
#   depends_on = [module.subnet, module.pip]
#   source     = "../../Module/bastian"
#   bastionvar = var.bastionvar

# }




# module "keyvault" {
#   depends_on = [module.rg]
#   source     = "../../Module/key vault"
#   keyvar     = var.keyvar

# }
module "sql-m" {
  depends_on = [module.rg]
  source     = "../../Module/mysql"
  sql        = var.sql
}