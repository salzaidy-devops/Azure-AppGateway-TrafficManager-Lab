variable "context" {
  type = map(string)
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vm_subnet_id" {
  type = string
}

variable "windows_vm_pattern" {
  description = "Windows virtual machine configuration pattern."

  type = object({
    vm_count = optional(number, 1)

    name_prefix          = string
    computer_name_prefix = optional(string, null)
    size                 = string
    admin_username       = string

    custom_data = optional(string, null)

    license_type = optional(string, null)
    timezone     = optional(string, null)
    zone         = optional(string, null)

    availability_set_id           = optional(string, null)
    proximity_placement_group_id  = optional(string, null)
    dedicated_host_id             = optional(string, null)
    dedicated_host_group_id       = optional(string, null)

    encryption_at_host_enabled = optional(bool, null)
    secure_boot_enabled        = optional(bool, null)
    vtpm_enabled               = optional(bool, null)
    patch_mode                 = optional(string, null)
    provision_vm_agent         = optional(bool, true)
    allow_extension_operations = optional(bool, true)

    identity = optional(object({
      type         = string
      identity_ids = optional(list(string), null)
    }), null)

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    os_disk = object({
      caching                         = string
      storage_account_type             = string
      disk_size_gb                     = optional(number, null)
      name_suffix                      = optional(string, "osdisk")
      write_accelerator_enabled        = optional(bool, null)
      disk_encryption_set_id           = optional(string, null)
      secure_vm_disk_encryption_set_id = optional(string, null)
      security_encryption_type         = optional(string, null)
    })

    nic = object({
      name_suffix                  = optional(string, "nic")
      enable_accelerated_networking = optional(bool, false)
      enable_ip_forwarding          = optional(bool, false)
      internal_dns_name_label       = optional(string, null)
      dns_servers                   = optional(list(string), null)
    })

    ip_configuration = object({
      name                          = optional(string, "ipconfig1")
      private_ip_address_allocation = optional(string, "Dynamic")
      private_ip_address            = optional(string, null)
      private_ip_address_version    = optional(string, "IPv4")
      primary                       = optional(bool, true)
    })

    public_ip = optional(object({
      enabled                 = optional(bool, false)
      allocation_method       = optional(string, "Static")
      sku                     = optional(string, "Standard")
      sku_tier                = optional(string, "Regional")
      domain_name_label       = optional(string, null)
      idle_timeout_in_minutes = optional(number, 4)
    }), {
      enabled = false
    })

    boot_diagnostics = optional(object({
      storage_account_uri = optional(string, null)
    }), null)

    shutdown_schedule = optional(object({
      enabled               = optional(bool, false)
      daily_recurrence_time = string
      timezone              = string

      notification_settings = optional(object({
        enabled         = optional(bool, false)
        time_in_minutes = optional(number, 30)
        webhook_url     = optional(string, null)
        email           = optional(string, null)
      }), null)
    }), {
      enabled               = false
      daily_recurrence_time = "1900"
      timezone              = "Central Standard Time"
    })

    secrets = optional(list(object({
      key_vault_id = string

      certificates = list(object({
        url   = string
        store = string
      }))
    })), [])

    data_disks = optional(map(object({
      name_suffix          = string
      lun                  = number
      disk_size_gb         = number
      storage_account_type = string
      caching              = optional(string, "ReadWrite")
      create_option        = optional(string, "Empty")
      zone                 = optional(string, null)
    })), {})

    extensions = optional(map(object({
      name                       = string
      publisher                  = string
      type                       = string
      type_handler_version       = string
      auto_upgrade_minor_version = optional(bool, true)
      settings                   = optional(string, null)
      protected_settings         = optional(string, null)
    })), {})

    gallery_applications = optional(map(object({
      gallery_application_version_id = string
      configuration_blob_uri         = optional(string, null)
      order                          = optional(number, null)
      tag                            = optional(string, null)
    })), {})

    # Not used by the VM resource directly. Useful as metadata only.
    vanity_urls = optional(list(string), [])

    tags = optional(map(string), {})
  })

}

variable "admin_password" {
  description = "Admin password for the Windows virtual machines."
  type        = string
  sensitive   = true
}