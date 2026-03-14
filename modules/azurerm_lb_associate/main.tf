
# data "azurerm_lb" "lb" {
#   for_each = var.lbassociate
#   name                = each.value.lb_name
#   resource_group_name = each.value.resource_group_name
# }

# data "azurerm_lb_backend_address_pool" "backend" {
#   name            = "BackEndAddressPool"
#   loadbalancer_id = data.azurerm_lb.lb.id
# }

# data "azurerm_network_interface" "nic" {
#     for_each = var.lbassociate
#   name                = each.value.nic_name
#   resource_group_name = each.value.resource_group_name
# }

# resource "azurerm_network_interface_backend_address_pool_association" "lbassociate" {
#     for_each = var.lbassociate
#   network_interface_id    = data.azurerm_network_interface.nic[each.key].id
#   ip_configuration_name   = "internal"
#   backend_address_pool_id = data.azurerm_lb_backend_address_pool.backend[each.key].id
# }