output "rgs" {
  description = "Map of created resource groups."
  value = {
    for k, rg in azurerm_resource_group.rg_block1 : k => {
      id       = rg.id
      name     = rg.name
      location = rg.location
    }
  }
}
