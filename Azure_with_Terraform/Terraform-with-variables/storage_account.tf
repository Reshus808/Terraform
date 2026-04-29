resource "azurerm_storage_account" "sa_block" {
  name                     = "reshusa1"
  resource_group_name      = azurerm_resource_group.tf_rg_block.name
  location                 = azurerm_resource_group.tf_rg_block.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
}