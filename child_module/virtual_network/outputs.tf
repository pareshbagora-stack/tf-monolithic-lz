output "vnets" {
  description = "Map of created virtual networks."
  value = {
    for k, vnet in azurerm_virtual_network.vnet_block : k => {
      id            = vnet.id
      name          = vnet.name
      address_space = vnet.address_space
    }
  }
}
