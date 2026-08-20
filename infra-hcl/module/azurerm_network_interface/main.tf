resource "azurerm_network_interface" "nic" {
    for_each = var.nics
  name = each.value.name
  resource_group_name = each.value.resource_group_name
  location = each.value.location

   dynamic "ip_configuration" {
    for_each = each.value.ip_configurations
    content {
     name                          = ip_configuration.value.name
    subnet_id                     = data.azurerm_subnet.subnet[ip_configuration.value.subnet_id].id
    private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    public_ip_address_id         = data.azurerm_public_ip.pip[ip_configuration.value.public_ip_address_id].id
    }
    
  }
}
variable "nics" {
    type = map(object({
        name = string
  resource_group_name = string
  location = string
  ip_configurations = map(object({
     name                          = string
    subnet_id                     = string
    private_ip_address_allocation = string
    public_ip_address_id         = string

  }))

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

data "azurerm_public_ip" "pip" {
    for_each = var.pips
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}
variable "pips" {
    type = map(object({
        name                = string
  resource_group_name = string
    }))
}