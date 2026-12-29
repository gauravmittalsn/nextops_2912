data "azurerm_resource_group" "rg" {
  for_each = var.vnet

  name = each.value.resource_group_name
}

resource "azurerm_virtual_network" "vnet" {
  for_each = var.vnet

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = each.value.location
  address_space       = each.value.address_space
}