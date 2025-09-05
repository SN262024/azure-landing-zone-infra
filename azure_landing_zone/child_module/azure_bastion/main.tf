resource "azurerm_public_ip" "bastion_pip" {
  name                = var.public_ip_name != "" ? var.public_ip_name : "${var.bastion_name}-pip"
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_bastion_host" "bastion" {
  name                = var.bastion_name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                 = "bastion-ip-config"
    subnet_id            = var.subnet_id           # must be AzureBastionSubnet id
    public_ip_address_id = azurerm_public_ip.bastion_pip.id
  }
}

variable "bastion_name" {}
variable "location" {}
variable "resource_group_name" {}
variable "subnet_id" {}
variable "public_ip_name" {
  type    = string
  default = ""
}
