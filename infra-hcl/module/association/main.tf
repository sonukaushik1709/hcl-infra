resource "azurerm_subnet_network_security_group_association" "association" {
    for_each = var.associations
  subnet_id                 = data.azurerm_subnet.subnet[each.value.subnet_id].id
  network_security_group_id = data.azurerm_network_security_group.nsg[each.value.network_security_group_id].id

}

variable "associations" {
  type = map(object({
    subnet_id                 = string
    network_security_group_id = string
  }))
}

data "azurerm_subnet" "subnet" {
    for_each = var.subnets
  name                 = each.value.name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}
variable "subnets" {
    type = map(object({
        name = string
       virtual_network_name = string
  resource_group_name  = string 
    }))
}

data "azurerm_network_security_group" "nsg" {
    for_each = var.nsgs
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}
variable "nsgs"{
    type = map(object({
        name           = string
  resource_group_name = string
    }))
}