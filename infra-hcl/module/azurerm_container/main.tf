resource "azurerm_storage_container" "container" {
    for_each = var.containers
    name = each.value.name
  storage_account_id = data.azurerm_storage_account.stg[each.value.storage_account_id].id
  container_access_type = each.value.container_access_type
}
data "azurerm_storage_account" "stg" {
    for_each = var.stgs
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}

variable "containers" {
    type = map(object({
         name = string
  storage_account_id = string
  container_access_type = string

    }))
}
variable "stgs"{
    type = map(object({
         name                = string
  resource_group_name = string

    }))
}