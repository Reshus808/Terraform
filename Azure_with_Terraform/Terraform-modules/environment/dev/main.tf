module "rgs" {
  source          = "../../modules/azurerm_resource_group"
  rgs             = var.rgs
  subscription_id = var.subscription_id
}

module "vnets" {
  depends_on      = [module.rgs]
  source          = "../../modules/azurerm_virtual_network"
  vnets           = var.vnets
  subscription_id = var.subscription_id
}

module "subnets" {
  depends_on      = [module.vnets]
  source          = "../../modules/azurerm_subnet"
  subnets         = var.subnets
  subscription_id = var.subscription_id
}
