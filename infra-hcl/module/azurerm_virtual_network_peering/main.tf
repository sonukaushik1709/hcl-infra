resource "azurerm_virtual_network_peering" "peering" {
  for_each = var.peerings

  name                      = each.value.name
  resource_group_name       = each.value.resource_group_name
  virtual_network_name      = each.value.virtual_network_name
  remote_virtual_network_id = data.azurerm_virtual_network.vnet[each.value.remote_virtual_network_id].id
}

variable "peerings" {
  type = map(object({
    name                      = string
    resource_group_name       = string
    virtual_network_name      = string
    remote_virtual_network_id = string
  }))
}

variable "vnets" {
  type = map(object({
    name                = string
    resource_group_name = string
  }))
}

data "azurerm_virtual_network" "vnet" {
  for_each = var.vnets

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}