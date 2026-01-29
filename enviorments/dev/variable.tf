variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
  }))
}

variable "networks" {
  type = map(object({
    vnet_name           = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    subnets = map(object({
       subnet_name = string
       address_prefixes = list(string)
    }))
  }))
}

variable "pips" {
  type = map(object({
    pip_name            = string
    resource_group_name = string
    location            = string
    allocation_method   = string
  }))

}

variable "bastions" {
  type = map(object({
    bastion_name         = string
    location             = string
    resource_group_name  = string
    bastion_data         = string
    virtual_network_name = string
    pip_data_name        = string
  }))

}

variable "vms" {
  type = map(object({
    nic_name             = string
    location             = string
    resource_group_name  = string
    vm_name              = string
    size                 = string
    admin_username       = string
    admin_password       = string
    publisher            = string
    offer                = string
    sku                  = string
    version              = string
    subnet_data          = string
    virtual_network_name = string
  }))

}