output "vms" {
  description = "Map of created virtual machines and network interfaces."
  value = {
    for k, vm in azurerm_linux_virtual_machine.vm_block : k => {
      id                 = vm.id
      name               = vm.name
      nic_id             = azurerm_network_interface.nic_block[k].id
      private_ip_address = azurerm_network_interface.nic_block[k].private_ip_address
    }
  }
}
