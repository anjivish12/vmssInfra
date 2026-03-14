variable "ag" {
    type = map(object({
      subnet_name = string
      virtual_network_name = string
      pip_name = string  
      name = string
      resource_group_name = string
      location = string
    }))
}