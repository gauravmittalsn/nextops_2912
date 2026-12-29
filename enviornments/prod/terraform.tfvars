rg = {
  prod = {
    name     = "prod-rg1"
    location = "eastus"
  }
}

vnet = {
  prod = {
    name                = "prod-vnet"
    resource_group_name = "prod-rg1"
    location            = "eastus"
    address_space       = ["10.2.0.0/16"]
  }
}

subnet = {
  app = {
    name                 = "prod-subnet"
    resource_group_name  = "prod-rg1"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.2.1.0/24"]
  }
}

vm = {
  prod_vm = {
    name                   = "prod-vm"
    resource_group_name    = "prod-rg1"
    location               = "eastus"
    size                   = "Standard_B1s"
    admin_username         = "azureuser"
    admin_password         = "azureuser123@"
    virtual_network_name   = "prod-vnet"
    subnet_name            = "prod-subnet"
    network_interface_name = "prod-vm-nic"
    public_ip_name         = "prod-vm-pip"
  }
}

# Set locally; do not commit the real password.

