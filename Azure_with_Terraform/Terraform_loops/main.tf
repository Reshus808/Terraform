terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.72.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg1" {
  for_each = toset(["rg1", "rg2", "rg3"])
  name     = each.value
  location = "West Europe"
}

variable "rg_name" {
  type = string
}

resource "azurerm_resource_group" "rg2" {
  name     = var.rg_name
  location = "West Europe"
}


# variable "rg_name1" {
#   type = list(string)
# }

# resource "azurerm_resource_group" "rg3" {
#   for_each = toset(var.rg_name1)
#   name     = each.value
#   location = "West Europe"
# }



# variable "rg_name2" {
#   type = map(string)
# }

# resource "azurerm_resource_group" "rg4" {
#   for_each = var.rg_name2
#   name     = each.key
#   location = each.value
# }