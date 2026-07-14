resource "azurerm_subnet" "subnet" {
  for_each             = var.subnets
  name                 = each.key
  virtual_network_name = each.value.vnet
  address_prefixes     = each.value.address_space
  resource_group_name  = each.value.rg_name
}