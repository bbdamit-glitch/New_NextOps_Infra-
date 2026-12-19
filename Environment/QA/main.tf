module "resource_group" {
  source = "../../module/azurerm_resource_group"
  rgs    = var.rgs
}

module "azurerm_vnet" {
  depends_on = [module.resource_group]
  source     = "../../module/aazurerm_vnet"
  vnets      = var.vnets
}

module "subnets" {
  depends_on = [module.azurerm_vnet]
  source     = "../../module/azurerm_subnet"
  subnets    = var.subnets
}

module "azurerm_vms" {
  depends_on = [module.subnets]
  source     = "../../module/azurerm_linux_virtual_machine"
  vms        = var.vms
}
