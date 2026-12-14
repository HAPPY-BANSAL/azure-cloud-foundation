variable "virtual_machines" {
  description = "Nested map of Azure Linux Virtual Machines with NIC, Public IP, and NSG association."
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
