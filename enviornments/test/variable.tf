variable "rg" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnet" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
  }))
}

variable "subnet" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "vm" {
  type = map(object({
    name                   = string
    resource_group_name    = string
    location               = string
    size                   = string
    admin_username         = string
    admin_password         = string
    virtual_network_name   = string
    subnet_name            = string
    network_interface_name = string
    public_ip_name         = string
  }))

}


