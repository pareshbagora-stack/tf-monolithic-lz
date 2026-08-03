
rgs = {
  rg1 = {
    name     = "my-dev-rg"
    location = "central india"
  }

  rg2 = {
    name     = "unused_rg"
    location = "central india"
  }

}

vnets = {
  vnet1 = {
    name                = "my-dev-vnet"
    location            = "central india"
    resource_group_name = "my-dev-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

snets = {
  snet1 = {
    name                 = "my-dev-fe-subnet"
    resource_group_name  = "my-dev-rg"
    virtual_network_name = "my-dev-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }

  snet2 = {
    name                 = "my-dev-be-subnet"
    resource_group_name  = "my-dev-rg"
    virtual_network_name = "my-dev-vnet"
    address_prefixes     = ["10.0.2.0/24"]
  }

  bastion_subnet = {
    name                 = "AzureBastionSubnet" # MUST be exactly "AzureBastionSubnet"
    resource_group_name  = "my-dev-rg"
    virtual_network_name = "my-dev-vnet"
    address_prefixes     = ["10.0.3.0/26"]      # Requires /26 or larger
  }
}

pips = {
  pip1 = {
    name                = "my-dev-pip1"
    location            = "central india"
    resource_group_name = "my-dev-rg"
    allocation_method   = "Static"
  }

  pip2 = {
    name                = "my-dev-pip2"
    location            = "central india"
    resource_group_name = "my-dev-rg"
    allocation_method   = "Static"
  }
}

vms = {
  vm1 = {
    nic_name             = "my-dev-nic1"
    location             = "central india"
    resource_group_name  = "my-dev-rg"
    subnet_name          = "my-dev-fe-subnet"
    virtual_network_name = "my-dev-vnet"
    pip_name             = "my-dev-pip1"
    vm_name              = "my-dev-fe-vm1"
    admin_username       = "devops-user1"
    admin_password       = "user1@pwd"
  }

  vm2 = {
    nic_name             = "my-dev-nic2"
    location             = "central india"
    resource_group_name  = "my-dev-rg"
    subnet_name          = "my-dev-be-subnet"
    virtual_network_name = "my-dev-vnet"
    pip_name             = "my-dev-pip2"
    vm_name              = "my-dev-be-vm2"
    admin_username       = "devops-user2"
    admin_password       = "user2@pwd"
  }
}

# bsts = {
#   bst1 = {
#     bastion_pip_name = "my-dev-bastion"
#     location = "central india"
#     resource_group_name = "my-dev-rg"
#     bastion_name = "my-dev-bastion"
    

#   }
# }