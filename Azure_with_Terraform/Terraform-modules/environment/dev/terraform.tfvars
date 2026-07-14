subscription_id = "1fe7dc73-27f9-4594-a95d-c45a84ccd3f1"

rgs = ["reshu-rg1", "reshu-rg2"]

vnets = {
  reshu-vnet1 = {
    name          = "reshu-vnet1"
    address_space = ["10.0.0.0/16"]
    rg_name       = "reshu-rg1"
    location      = "East US"
  }
}

subnets = {
  reshu-subnet = {
    vnet          = "reshu-vnet1"
    rg_name       = "reshu-rg1"
    address_space = ["10.0.1.0/24"]
  }
}
