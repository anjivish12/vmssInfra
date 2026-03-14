
# data "azurerm_public_ip" "pip" {
#   for_each = var.vmss
#   name                = each.value.pip_name
#   resource_group_name = each.value.resource_group_name
# }

resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
    for_each = var.vmss
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = each.value.sku
  instances           = each.value.instances
  admin_username      = each.value.admin_username
  admin_password =  each.value.admin_password
  disable_password_authentication = false

  dynamic "source_image_reference" {
    for_each = each.value.source_image_reference
    content {
      publisher = source_image_reference.value.publisher
      offer = source_image_reference.value.offer
      sku = source_image_reference.value.sku
      version = source_image_reference.value.version
    }
  }

  dynamic "os_disk" {
    for_each = each.value.os_disk
    content {
      storage_account_type = os_disk.value.storage_account_type
      caching = os_disk.value.caching
    }
  }

  dynamic "network_interface" {
    for_each = each.value.network_interface
    content {
      name = network_interface.value.name
      primary = true
      network_security_group_id  = network_interface.value.network_security_group_id

    dynamic "ip_configuration" {
        for_each = network_interface.value.ip_configuration
        content {
          name = ip_configuration.value.name
          primary = true
          subnet_id = data.azurerm_subnet.subnet[each.key].id
          application_security_group_ids = ip_configuration.value.application_security_group_ids
          load_balancer_backend_address_pool_ids  = ip_configuration.value.load_balancer_backend_address_pool_ids
          dynamic "public_ip_address"  {
            for_each = ip_configuration.value.public_ip_address
            content {
                name = public_ip_address.value.name
            }

          }
        }
    }
    
  }
  }

  custom_data = each.value.custom_data != null ? base64encode(file(each.value.custom_data)) : null

# custom_data = base64encode(file(each.value.custom_data))

}
data "azurerm_subnet" "subnet" {
    for_each = var.vmss
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}