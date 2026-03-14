variable "rg" {
  type = map(object({
    name     = string
    location = string
  }))
}
variable "vnets" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)

    subnet = list(object({
      name             = string
      address_prefixes = list(string)
    }))
  }))
}

variable "pip" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
  }))
}

variable "vmss" {
  type = map(object({
    #   pip_name = string
    subnet_name          = string
    virtual_network_name = string
    name                 = string
    resource_group_name  = string
    location             = string
    sku                  = string
    instances            = number
    admin_username       = string
    admin_password       = string

    source_image_reference = list(object({
      offer     = string
      publisher = string
      sku       = string
      version   = string
    }))

    os_disk = list(object({
      storage_account_type = string
      caching              = string
    }))
    network_interface = list(object({
      name = string
      network_security_group_id = optional(string)
      ip_configuration = list(object({
        name                                   = string
        application_security_group_ids         = optional(set(string))
        load_balancer_backend_address_pool_ids = optional(set(string))
        public_ip_address = optional(list(object({
          name = string
        })))
      }))
    }))
    custom_data = optional(string)
  }))
}

variable "lb" {
  type = map(object({
    pip_name            = string
    name                = string
    resource_group_name = string
    location            = string
  }))
}

variable "ag" {
  type = map(object({
    subnet_name          = string
    virtual_network_name = string
    pip_name             = string
    name                 = string
    resource_group_name  = string
    location             = string
  }))
}

# variable "backend_pool_ids" {
#   type = map(string)
#   default = {}
# }

variable "nsg" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    security_rule = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))

}
