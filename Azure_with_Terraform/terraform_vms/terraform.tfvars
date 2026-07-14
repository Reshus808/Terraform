rg_name1  = "rgname1"
location1 = "eastus"
rg_names2 = ["rgname2", "rgname3"]
locations = ["eastus", "westus"]


rgname_using_map = {
  rgname4 = "eastus"
  rgname5 = "westus"
}

storage_account_using_nested = {
  sa1 = {
    location = "eastus"
    rg_name  = "rgname4"
    at       = "Standard"
    art      = "LRS"
  }
  sa2 = {
    location = "westus"
    rg_name  = "rgname5"
    at       = "Standard"
    art      = "LRS"
  }
}
