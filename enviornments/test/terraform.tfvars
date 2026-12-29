rg = {
  test = {
    name     = "test-rg1"
    location = "eastus"
  }
}

vnet = {
  test = {
    name                = "test-vnet"
    resource_group_name = "test-rg1"
    location            = "eastus"
    address_space       = ["10.1.0.0/16"]
  }
}

subnet = {
  app = {
    name                 = "test-subnet"
    resource_group_name  = "test-rg1"
    virtual_network_name = "test-vnet"
    address_prefixes     = ["10.1.1.0/24"]
  }
}

vm = {
  test_vm = {
    name                   = "test-vm"
    resource_group_name    = "test-rg1"
    location               = "eastus"
    size                   = "Standard_B1s"
    admin_username         = "azureuser"
    admin_password         = "azureuser123@"
    virtual_network_name   = "test-vnet"
    subnet_name            = "test-subnet"
    network_interface_name = "test-vm-nic"
    public_ip_name         = "test-vm-pip"
  }
}

# Set locally; do not commit the real password.

