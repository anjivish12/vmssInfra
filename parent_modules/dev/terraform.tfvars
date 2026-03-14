rg = {
  rg1 = {
    name     = "rg-anjali"
    location = "Central India"
  }
}

vnets = {
  vnet1 = {
    name                = "vnet"
    resource_group_name = "rg-anjali"
    location            = "Central India"
    address_space       = ["10.0.0.0/16"]

    subnet = [
      {
        name             = "vmss_subnet"
        address_prefixes = ["10.0.1.0/24"]
      },
      {
        name             = "ag-subnet"
        address_prefixes = ["10.0.2.0/24"]
      }
    ]
  }
}

pip = {
  pip1 = {
    name                = "lb-pip"
    resource_group_name = "rg-anjali"
    location            = "Central india"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "ag-pip"
    resource_group_name = "rg-anjali"
    location            = "Central india"
    allocation_method   = "Static"
  }
  frontend_pip = {
    name                = "frontend-pip1"
    resource_group_name = "rg-anjali"
    location            = "Central india"
    allocation_method   = "Static"
  }
  backend_pip = {
    name                = "backend-pip2"
    resource_group_name = "rg-anjali"
    location            = "Central india"
    allocation_method   = "Static"
  }
}

vmss = {
  vmss1 = {
    subnet_name          = "vmss_subnet"
    virtual_network_name = "vnet"
    name                 = "frontendvmss"
    resource_group_name  = "rg-anjali"
    location             = "Central India"
    sku                  = "Standard_D2s_v3"
    instances            = 2
    admin_username       = "vm1"
    admin_password       = "Anjali@12345"
    source_image_reference = [{
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }]
    os_disk = [{
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }]
    network_interface = [{
      name = "nic1"

      ip_configuration = [{
        name = "internal"
        public_ip_address = [{
          name = "frontend-pip1"
        }]
      }]
    }]
    custom_data = "/nginx.sh"

  }

  vmss2 = {
    subnet_name          = "vmss_subnet"
    virtual_network_name = "vnet"
    name                 = "backendvmss"
    resource_group_name  = "rg-anjali"
    location             = "Central India"
    sku                  = "Standard_D2s_v3"
    instances            = 2
    admin_username       = "vm2"
    admin_password       = "Anjali@12345"
    source_image_reference = [{
      offer     = "0001-com-ubuntu-server-focal"
      publisher = "canonical"
      sku       = "20_04-lts"
      version   = "latest"
    }]
    os_disk = [{
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }]
    network_interface = [{
      name = "nic2"

      ip_configuration = [{
        name = "internal"
        # load_balancer_backend_address_pool_ids = (
        #   each.key == "vmss2" ?
        #   [var.backend_pool_ids["lb1"]] :
        #   null
        # )
        public_ip_address = [{
          name = "backend-pip2"
        }]
      }]
    }]
  }
}

lb = {
  lb1 = {
    pip_name            = "lb-pip"
    name                = "lb"
    resource_group_name = "rg-anjali"
    location            = "Central India"

  }
}
ag = {
  ag1 = {
    subnet_name          = "ag-subnet"
    virtual_network_name = "vnet"
    pip_name             = "ag-pip"
    name                 = "ag"
    resource_group_name  = "rg-anjali"
    location             = "Central India"
  }
}

nsg = {
  nsg1 = {
    name                = "frontendnsg"
    location            = "Central India"
    resource_group_name = "rg-anjali"
    security_rule = [{
      name                       = "HTTP"
      priority                   = 101
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "80"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      name                       = "SSH"
      priority                   = 102
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "22"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      name                       = "8000"
      priority                   = 103
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "8000"
      destination_port_range     = "8000"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
    ]
  }
}