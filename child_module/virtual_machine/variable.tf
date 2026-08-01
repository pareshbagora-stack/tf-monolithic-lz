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