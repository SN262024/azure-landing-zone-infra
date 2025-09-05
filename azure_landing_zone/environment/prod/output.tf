# Resource Group
output "resource_group_name" {
  description = "Resource Group Name"
  value       = module.resource-group.resource_group_name
}

# Virtual Network
output "vnet_name" {
  description = "Virtual Network Name"
  value       = module.virtual-network.vnet_name
}

# Subnet
output "subnet_id" {
  description = "Subnet ID"
  value       = module.subnet.subnet_id
}

# Public IP
output "public_ip_id" {
  description = "Public IP ID"
  value       = module.public_ip.public_ip_id
}

# VM
output "vm_name" {
  description = "Virtual Machine Name"
  value       = "surendra-vm"
}

# NSG
output "nsg_id" {
  description = "NSG ID"
  value       = module.vm_nsg.nsg_id
}

# Bastion
output "bastion_name" {
  description = "Azure Bastion Host Name"
  value       = "surendra-bastion"
}

# Load Balancer
output "lb_name" {
  description = "Azure Load Balancer Name"
  value       = "surendra-lb"
}
