output "pips" {
  description = "Map of created public IPs."
  value = {
    for k, pip in azurerm_public_ip.pip_block : k => {
      id         = pip.id
      name       = pip.name
      ip_address = pip.ip_address
    }
  }
}
