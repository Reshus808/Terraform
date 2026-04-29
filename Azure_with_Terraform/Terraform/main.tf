terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.70.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "Reshu_Rg_Terraform1"
    storage_account_name = "reshustorageaccount1"
    container_name       = "reshucontainer2"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}


resource "azurerm_resource_group" "tf_rg_block" {
  name     = "Reshu_Rg_Terraform1"
  location = "West Europe"
}

# explicit dependency
resource "azurerm_storage_account" "tf_storage_block" {
  name                     = "reshustorageaccount1"
  resource_group_name      = "Reshu_Rg_Terraform1"
  location                 = "West Europe"
  account_tier             = "Standard"
  account_replication_type = "GRS"
  depends_on               = [azurerm_resource_group.tf_rg_block]
}

# implicit dependency
resource "azurerm_storage_account" "tf_storage_block2" {
  name                     = "reshustorageaccount2"
  resource_group_name      = azurerm_resource_group.tf_rg_block.name
  location                 = azurerm_resource_group.tf_rg_block.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
}

resource "azurerm_storage_container" "tf_container_block" {
  name                  = "reshucontainer"
  storage_account_id    = azurerm_storage_account.tf_storage_block2.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "tf_container_block1" {
  name                  = "reshucontainer2"
  storage_account_id    = azurerm_storage_account.tf_storage_block.id
  container_access_type = "private"
}