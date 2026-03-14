module "rg" {
  source = "../../modules/azurerm_rg"
  rg     = var.rg
}

module "vnets" {
  depends_on = [module.rg]
  source     = "../../modules/azurerm_vnet"
  vnets      = var.vnets
}

module "pip" {
  depends_on = [module.rg]
  source     = "../../modules/azurerm_pip"
  pip        = var.pip
}

module "vmss" {
  depends_on = [module.rg, module.vnets, module.lb]
  source     = "../../modules/azurerm_vmss"
  vmss       = var.vmss
  # backend_pool_ids = module.lb.backend_pool_ids
}


module "lb" {
  depends_on = [module.rg, module.pip]
  source     = "../../modules/azurerm_lb"
  lb         = var.lb
}
# module "lbassociate" {
#     depends_on = [ module.lb,module.vmss ]
#     source = "../../modules/azurerm_lb_associate"
#     lbassociate =  var.lbassociate

# }

module "ag" {
  depends_on = [module.rg, module.pip, module.vnets]
  source     = "../../modules/azurerm_ag"
  ag         = var.ag

}

module "nsg" {
  depends_on = [module.rg]
  source     = "../../modules/azurerm_nsg"
  nsg        = var.nsg

}