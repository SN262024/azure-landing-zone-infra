# env/prod/main.tf

# Resource Group
module "resource-group" {
  source              = "../../child_module/azure_resource_group"
  resource_group_name = "surendra-rg"
  location            = var.location
}


# Virtual Network
module "virtual-network" {
  source               = "../../child_module/azure_virtual_network"
  virtual_network_name = "surendra-vnet"
  address_space        = ["10.0.0.0/16"]
  resource_group_name  = module.resource-group.resource_group_name
  location             = var.location
}

# Subnet for VM (normal subnet)
module "subnet" {
  source               = "../../child_module/azure_subnet"
  subnet_name          = "surendra-subnet"
  resource_group_name  = module.resource-group.resource_group_name
  virtual_network_name = module.virtual-network.vnet_name
  address_prefixes     = ["10.0.2.0/24"]
}

# Subnet for Bastion (MUST be named AzureBastionSubnet)
module "subnet_bastion" {
  source               = "../../child_module/azure_subnet"
  subnet_name          = "AzureBastionSubnet" # <- exact name required
  resource_group_name  = module.resource-group.resource_group_name
  virtual_network_name = module.virtual-network.vnet_name
  address_prefixes     = ["10.0.3.0/27"] # small CIDR for Bastion
}

# Public IP
module "public_ip" {
  source              = "../../child_module/azure_public_ip"
  public_ip_name      = "surendra-pip"
  resource_group_name = module.resource-group.resource_group_name
  location            = var.location
}



# NSG
module "vm_nsg" {
  source              = "../../child_module/azure_network_security_group"
  nsg_name            = "surendra-nsg"
  resource_group_name = module.resource-group.resource_group_name
  location            = var.location
}

# Virtual Machine (pass subnet_id, not subnet name)
module "virtual-machine" {
  source              = "../../child_module/azure_virtual_machine"
  nic_name            = "surendra-nic"
  resource_group_name = module.resource-group.resource_group_name
  location            = var.location
  vm_name             = "surendra-vm"

  subnet_id = module.subnet.subnet_id
  nsg_id    = module.vm_nsg.nsg_id
  # public_ip_id nahi dena 👈
  # pass Key Vault secrets
  
}



# Bastion (use the Bastion-subnet id)
module "bastion" {
  source              = "../../child_module/azure_bastion"
  bastion_name        = "surendra-bastion"
  resource_group_name = module.resource-group.resource_group_name
  location            = var.location

  subnet_id = module.subnet_bastion.subnet_id # <- pass bastion subnet id
}

# Load Balancer
module "load_balancer" {
  source              = "../../child_module/azure_load_balancer"
  lb_name             = "surendra-lb"
  resource_group_name = module.resource-group.resource_group_name
  location            = var.location

  # 👇 Load Balancer ko public IP attach karo
  public_ip_id = module.public_ip.public_ip_id
  nic_id       = module.virtual-machine.nic_id
}
