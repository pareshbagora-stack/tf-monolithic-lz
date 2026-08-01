variable "rgs" {
  description = "Map of resource group configurations."
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnets" {
  description = "Map of virtual network configurations."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}

variable "snets" {
  description = "Map of subnet configurations."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
    location             = optional(string)
  }))
}

variable "pips" {
  description = "Map of public IP configurations."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
  }))
}

variable "vms" {
  description = "Map of virtual machine configurations."
  type = map(object({
    nic_name             = string
    location             = string
    resource_group_name  = string
    subnet_name          = string
    virtual_network_name = string
    pip_name             = string
    vm_name              = string
    admin_username       = string
    admin_password       = string
  }))
}


# variable "bsts" {
#   description = "Map of azure bastion configurations."
#   type = map(object({
#     bastion_pip_name     = string
#     location             = string
#     resource_group_name  = string
#     bastion_name         = string
#     bastion_subnet_id    = string
#   }))
# }
