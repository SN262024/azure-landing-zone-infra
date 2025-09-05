resource "azurerm_lb" "lb" {
  name                = var.lb_name
  location            = var.location
  resource_group_name = var.resource_group_name

  frontend_ip_configuration {
    name                 = "LoadBalancerFrontEnd"
    public_ip_address_id = var.public_ip_id   # 👈 yaha connect hoga
  }
}

resource "azurerm_lb_backend_address_pool" "bpepool" {
  loadbalancer_id     = azurerm_lb.lb.id
  name                = "BackEndPool"
}

# Associate VM NIC to LB backend pool
resource "azurerm_network_interface_backend_address_pool_association" "nic_lb_association" {
   network_interface_id    = var.nic_id   # <-- from VM module output
  ip_configuration_name   = "internal"                     # ip config name from VM NIC
  backend_address_pool_id = azurerm_lb_backend_address_pool.bpepool.id
}


variable "lb_name" {}
variable "location" {}
variable "resource_group_name" {}
variable "public_ip_id" {}
# variable "public_ip_id" {
#   description = "The ID of the public IP address to associate with the load balancer"
#   type        = string
# }
variable "nic_id" {
  description = "The ID of the network interface to associate with the backend pool"
  type        = string
}