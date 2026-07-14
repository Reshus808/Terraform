resource "azurerm_virtual_network" "terraform_vm_block" {
  name                = var.vnet_name
  location            = "eastus"
  resource_group_name = azurerm_resource_group.terraform_rg_block1.name
  address_space       = ["10.0.0.0/16"]

  subnet {
    name             = "subnet1"
    address_prefixes = ["10.0.1.0/24"]
  }

  subnet {
    name             = "subnet2"
    address_prefixes = ["10.0.2.0/24"]
  }
}


resource "azurerm_subnet" "terraform_vm_subnet_block" {
  name                 = "subnet3"
  resource_group_name  = azurerm_resource_group.terraform_rg_block1.name
  virtual_network_name = azurerm_virtual_network.terraform_vm_block.name
  address_prefixes     = ["10.0.3.0/24"]
}

resource "azurerm_network_interface" "terraform_vm_nic_block" {
  name                = "nic_card"
  location            = azurerm_resource_group.terraform_rg_block1.location
  resource_group_name = azurerm_resource_group.terraform_rg_block1.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.terraform_vm_subnet_block.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "terraform_vm_block" {
  name                            = var.vnet_name
  resource_group_name             = azurerm_resource_group.terraform_rg_block1.name
  location                        = azurerm_resource_group.terraform_rg_block1.location
  size                            = "Standard_DS1_v2"
  admin_username                  = "adminuser"
  admin_password                  = "P@ssw0rd1234"
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.terraform_vm_nic_block.id,
  ]


  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }
}