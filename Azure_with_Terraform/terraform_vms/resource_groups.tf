resource "azurerm_resource_group" "terraform_rg_block1" {
  name     = var.rg_name1
  location = var.location1
}

resource "azurerm_resource_group" "terraform_rg_block2" {
  for_each = toset(var.rg_names2)
  name     = each.value
  # location = var.locations[index(var.rg_names2, each.value)]
  location = "eastus"
}

resource "azurerm_resource_group" "terraform_rg_block3" {
  for_each = var.rgname_using_map
  name     = each.key
  location = each.value
}


resource "azurerm_storage_account" "storage_account_block" {
  for_each                 = var.storage_account_using_nested
  name                     = each.key
  location                 = each.value.location
  resource_group_name      = each.value.rg_name
  account_tier             = each.value.at
  account_replication_type = each.value.art
}



