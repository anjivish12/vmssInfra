
data "azurerm_subnet" "subnet" {
    for_each = var.ag
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_public_ip" "pip" {
  for_each = var.ag
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_application_gateway" "network" {
    for_each = var.ag
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 2
  }

  gateway_ip_configuration {
    name      = "my-gateway-ip-configuration"
    subnet_id = data.azurerm_subnet.subnet[each.key].id
  }

  frontend_port {
    name = "frontport"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "frontend_ip"
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }

  backend_address_pool {
    name = "backendpool"
  }

  backend_http_settings {
    name                  = "backendsetting"
    cookie_based_affinity = "Disabled"
    path                  = "/path1/"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 60
  }

  http_listener {
    name                           = "ag-listener"
    frontend_ip_configuration_name = "frontend_ip"
    frontend_port_name             = "frontport"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "rule"
    priority                   = 9
    rule_type                  = "Basic"
    http_listener_name         = "ag-listener"
    backend_address_pool_name  = "backendpool"
    backend_http_settings_name = "backendsetting"
  }
}