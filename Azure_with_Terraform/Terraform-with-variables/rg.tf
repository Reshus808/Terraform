variable "rg" {}
variable "rg_with_name" {
  type    = string
  default = "reshu_rg_name"
}
variable "location" {
  type    = string
  default = "West Europe"
}

resource "azurerm_resource_group" "tf_rg_block" {
  name     = var.rg_with_name
  location = var.location
}
