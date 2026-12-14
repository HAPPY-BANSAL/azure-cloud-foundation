variable "network_security_groups" {
  description = "Nested map of Azure Network Security Groups and security rules to create."
  type = map(object({
    name                = string
    resource_group_name = string
    tags                = optional(map(string), {})
    security_rules = map(object({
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
