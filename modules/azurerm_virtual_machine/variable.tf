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


