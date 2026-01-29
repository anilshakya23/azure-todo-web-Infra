data "azurerm_subnet" "bastion_subnet_data" {
  for_each             = var.bastions
  name                 = each.value.bastion_data
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}


data "azurerm_public_ip" "pip-data" {
  for_each            = var.bastions
  name                = each.value.pip_data_name
  resource_group_name = each.value.resource_group_name
}