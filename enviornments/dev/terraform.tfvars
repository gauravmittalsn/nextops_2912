rg = {
  dev = {
    name     = "dev-rg1"
    location = "eastus"
  }
}

vnet = {
  dev = {
    name                = "dev-vnet"
    resource_group_name = "dev-rg1"
    location            = "eastus"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet = {
  app = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg1"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vm = {
  dev_vm = {
    name                   = "dev-vm"
    resource_group_name    = "dev-rg1"
    location               = "eastus"
    size                   = "Standard_B1s"
    admin_username         = "azureuser"
    admin_password         = "azureuser123@"
    virtual_network_name   = "dev-vnet"
    subnet_name            = "dev-subnet"
    network_interface_name = "dev-vm-nic"
    public_ip_name         = "dev-vm-pip"
  }
}
