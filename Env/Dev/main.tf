module "resource_group" {
  source = "../../Modules/azurerm_resource_group"
  rgs    = var.rgs
}


module "vnet" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_virtual_network"
  vnets      = var.vnets
}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../../Modules/azurerm_subnet"
  subnets    = var.subnets
  bastions   = var.bastions
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_public_ip"
  pips       = var.pips
  pips_new   = var.pips_new
}

module "nic" {
  depends_on = [module.subnet, module.public_ip]
  source     = "../../Modules/azurerm_nic"
  nics       = var.nics
}

module "vm" {
  depends_on = [module.nic]
  source     = "../../Modules/azurerm_linux_virtual_machine"
  vms        = var.vms
}

module "storage_account" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_storage_acccount"
  stas       = var.stas
}

module "container" {
  depends_on = [module.storage_account]
  source     = "../../Modules/azurerm_storage_container"
  conts      = var.conts
}