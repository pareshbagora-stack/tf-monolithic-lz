output "snets" {
  description = "Map of created subnets."
  value = {
    for k, snet in azurerm_subnet.subnet_block : k => {
      id                   = snet.id
      name                 = snet.name
      address_prefixes     = snet.address_prefixes
      virtual_network_name = snet.virtual_network_name
    }
  }
}
