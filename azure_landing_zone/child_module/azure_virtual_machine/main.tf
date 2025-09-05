# child_module/azure_virtual_machine/main.tf
resource "azurerm_network_interface" "nic" {
  name                = var.nic_name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_id != null ? var.public_ip_id : null
  }
}



resource "azurerm_windows_virtual_machine" "vm" {
  name                = var.vm_name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = "Standard_B1s"
  admin_username      = "azureuser"
  admin_password      = "Password@1234"
  network_interface_ids = [
    azurerm_network_interface.nic.id,
  ]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2019-Datacenter"
    version   = "latest"
  }
}

variable "nic_name" {}
variable "resource_group_name" {}
variable "location" {}
variable "vm_name" {}
variable "subnet_id" {}        # <- new variable (expects subnet id)
# variable "public_ip_id" {}
variable "nsg_id" {}
variable "public_ip_id" {
  type    = string
  default = null
}


