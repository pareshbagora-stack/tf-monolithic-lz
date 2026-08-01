variable "bsts" {
  description = "Map of azure bastion configurations."
  type = map(object({
    bastion_pip_name     = string
    location             = string
    resource_group_name  = string
    bastion_name         = string
    bastion_subnet_id    = string
  }))
}