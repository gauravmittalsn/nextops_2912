moved {
  from = module.network_interface.azurerm_network_interface.nic
  to   = module.virtual_machine.azurerm_network_interface.nic
}

module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rg     = var.rg
}

module "virtual_network" {
  source = "../../modules/azurerm_virtual_network"
  vnet   = var.vnet

  depends_on = [module.resource_group]
}

module "subnet" {
  source = "../../modules/azurerm_subnet"
  subnet = var.subnet

  depends_on = [module.virtual_network]
}

module "virtual_machine" {
  source     = "../../modules/azurerm_virtual_machine"
  vm         = var.vm
  depends_on = [module.subnet]
}
