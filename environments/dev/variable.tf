variable "resource_groups" {
  description = "Nested map of Azure Resource Groups."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "virtual_networks" {
  description = "Nested map of Azure Virtual Networks."
  type = map(object({
    name                = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string), {})
  }))
}

variable "subnets" {
  description = "Nested map of Azure Subnets."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "public_ips" {
  description = "Nested map of Azure Public IPs."
  type = map(object({
    name                = string
    resource_group_name = string
    allocation_method   = optional(string, "Static")
    sku                 = optional(string, "Standard")
    tags                = optional(map(string), {})
  }))
}

variable "network_security_groups" {
  description = "Nested map of Azure Network Security Groups and rules."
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

variable "virtual_machines" {
  description = "Nested map of Azure Linux Virtual Machines."
  type = map(object({
    vm_name                       = string
    resource_group_name           = string
    virtual_network_name          = string
    subnet_name                   = string
    nic_name                      = string
    ip_configuration_name         = optional(string, "internal")
    private_ip_address_allocation = optional(string, "Dynamic")
    public_ip_name                = optional(string)
    network_security_group_name   = string
    size                          = string
    admin_username                = string
    admin_password                = string
    os_disk = object({
      caching              = optional(string, "ReadWrite")
      storage_account_type = optional(string, "Standard_LRS")
    })
    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    tags = optional(map(string), {})
  }))
}
