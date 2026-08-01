output "resource_groups" {
  description = "Resource group details."
  value       = module.rg-module.rgs
}

output "public_ip_addresses" {
  description = "Public IP details and allocated addresses."
  value       = module.pip-module.pips
}

output "virtual_machines" {
  description = "Virtual machine details and private IP addresses."
  value       = module.vm-module.vms
}
