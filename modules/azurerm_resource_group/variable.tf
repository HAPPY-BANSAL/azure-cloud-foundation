variable "resource_groups" {
  description = "Nested map of Azure Resource Groups to create."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}
