
data "azurerm_public_ip" "pip" {
  for_each = var.lb
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_lb" "lb" {
    for_each = var.lb
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}
resource "azurerm_lb_backend_address_pool" "backendpool" {
        for_each = var.lb
  loadbalancer_id = azurerm_lb.lb[each.key].id
  name            = "BackEndAddressPool"
}

resource "azurerm_lb_probe" "probe" {
        for_each = var.lb
  loadbalancer_id = azurerm_lb.lb[each.key].id
  name            = "ssh-running-probe"
  port            = 8000 
}

resource "azurerm_lb_rule" "rule" {
        for_each = var.lb
  loadbalancer_id                = azurerm_lb.lb[each.key].id
  name                           = "LBRule"
  protocol                       = "Tcp"
  frontend_port                  = 8000
  backend_port                   = 8000
  frontend_ip_configuration_name = "PublicIPAddress"
  probe_id = azurerm_lb_probe.probe[each.key].id
  backend_address_pool_ids = [azurerm_lb_backend_address_pool.backendpool[each.key].id]
}

output "backend_pool_ids" {
  value = {
    for key, pool in azurerm_lb_backend_address_pool.backendpool :
    key => pool.id
  }
}
