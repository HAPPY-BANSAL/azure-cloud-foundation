variable "virtual_networks" {
  description = "Nested map of Azure Virtual Networks to create."
  type = map(object({
    name                = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string), {})
  }))
}
