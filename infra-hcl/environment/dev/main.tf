module "rg" {
  source = "../../module/azurerm_resource_group"
  rgs    = var.rgs
}

module "stg" {
  depends_on = [module.rg]
  source     = "../../module/azurerm_storage_account"
  stgs       = var.stgs

}
module "container" {
  source = "../../module/azurerm_container"
  depends_on = [module.stg]
  containers = var.containers
  stgs = var.stgs
}
module "vnet" {
  source = "../../module/azurerm_virtual_network"
  depends_on = [module.rg]
  vnets = var.vnets
}

module "nsg" {
  depends_on = [module.rg]
  source = "../../module/azurerm_network_security_group"
  nsgs = var.nsgs
}

module "associations" {
  depends_on = [module.rg,module.vnet,module.nsg]
  source = "../../module/association"
  associations = var.associations
  subnets   = var.subnets
  nsgs = var.nsgs
}

module "peering" {
  source = "../../module/azurerm_virtual_network_peering"
  depends_on = [module.rg,module.vnet]
  peerings = var.peerings
  vnets = var.vnets
}

module "pip" {
  depends_on = [module.rg]
  source = "../../module/azurerm_public_ip"
  pips = var.pips
}

module "nic" {
  depends_on = [module.rg,module.vnet,module.pip]
  source = "../../module/azurerm_network_interface"
  nics = var.nics
  subnets = var.subnets
  pips = var.pips
}

module "vm" {
  source = "../../module/azurerm_linux_virtual_machine"
  depends_on = [module.rg,module.vnet,module.pip,module.nic]
  vms = var.vms
  nics = var.nics
}