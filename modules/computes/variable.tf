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
