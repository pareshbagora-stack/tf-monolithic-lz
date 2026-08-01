variable "vnets" {
  description = "Map of virtual network configurations."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}