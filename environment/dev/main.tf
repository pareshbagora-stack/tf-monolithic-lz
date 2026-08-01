module "rg-module" {
  source = "../../child_module/resource_group"
  rgs    = var.rgs
}

module "vnet-module" {
  depends_on = [module.rg-module]
  source     = "../../child_module/virtual_network"
  vnets      = var.vnets
}

module "snet-module" {
  depends_on = [module.vnet-module]
  source     = "../../child_module/subnet"
  snets      = var.snets
}

module "pip-module" {
  depends_on = [module.rg-module]
  source     = "../../child_module/public_IP"
  pips       = var.pips
}

module "vm-module" {
  depends_on = [module.snet-module, module.pip-module]
  source     = "../../child_module/virtual_machine"
  vms        = var.vms
}

module "bastion-module" {
  depends_on = [module.snet-module, module.pip-module]
  source     = "../../child_module/bastion"
  bsts = {
    bst1 = {
      bastion_pip_name    = "my-dev-bastion-pip"
      location            = "central india"
      resource_group_name = "my-dev-rg"
      bastion_name        = "my-dev-bastion"
      bastion_subnet_id   = module.snet-module.snets["bastion_subnet"].id
    }
  }
  
}
