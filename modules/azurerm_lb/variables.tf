variable "lb" {
    type = map(object({
      pip_name = string
      name = string
      resource_group_name = string
      location = string
    }))
}