module "rg" {
  source = "../../modules/azurerm_rg"
  rgs    = var.rgs
}

module "network" {
  depends_on = [ module.rg ]
  source   = "../../modules/azurerm_network"
  networks = var.networks
}

module "computes" {
  depends_on = [ module.network, module.rg, module.bastion ]
  source = "../../modules/computes"
  vms    = var.vms
}

module "pip" {
  depends_on = [ module.rg ]
  source = "../../modules/azurerm_pip"
  pips   = var.pips
}

module "bastion" {
  depends_on = [ module.rg, module.pip ]
    source = "../../modules/azurerm_bastion"
    bastions = var.bastions
}