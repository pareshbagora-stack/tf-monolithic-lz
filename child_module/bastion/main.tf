resource "azurerm_public_ip" "bastion_pip" {
  for_each            = var.bsts
  name                = each.value.bastion_pip_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_bastion_host" "bastion" {
  for_each            = var.bsts  
  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = "Basic"

  ip_configuration {
    name                 = "bastion-ip-config"
    subnet_id            = each.value.bastion_subnet_id
    public_ip_address_id = azurerm_public_ip.bastion_pip[each.key].id
  }
}