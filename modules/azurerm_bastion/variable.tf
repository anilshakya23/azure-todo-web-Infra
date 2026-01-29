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
