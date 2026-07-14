resource "azurerm_resource_group" "rg_block" {
  for_each = toset(var.rgs)
  name     = each.value
  location = "westus"
}