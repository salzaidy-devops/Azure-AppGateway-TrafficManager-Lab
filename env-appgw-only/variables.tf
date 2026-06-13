variable "tenant_id" {
  type = string
}

variable "subscription_id" {
  type = string
}

variable "client_id" {
  type = string
}

variable "client_secret" {
  type      = string
  sensitive = true
}

variable "location" {
  type = string
}

# HERE: Add more variables as needed for network

# ##################################################################
#
#
# ------------------ FOR VIRTUAL NETWORK VARIABLES ------------------
#
#
# ##################################################################

variable "vnet_pattern" {
  description = "Virtual network configuration, including address space, DNS servers, tags, subnets, delegations, and service endpoints."

  type = object({
    name                    = string
    address_space           = list(string)
    dns_servers             = optional(list(string), null)
    bgp_community           = optional(string, null)
    edge_zone               = optional(string, null)
    flow_timeout_in_minutes = optional(number, null)
    tags                    = optional(map(string), {})

    subnets = map(object({
      name             = string
      address_prefixes = list(string)

      private_endpoint_network_policies             = optional(string, null)
      private_link_service_network_policies_enabled = optional(bool, null)
      service_endpoints                             = optional(list(string), [])
      service_endpoint_policy_ids                   = optional(list(string), [])
      default_outbound_access_enabled               = optional(bool, null)
      # additional_routes_enabled                        = optional(bool, null)
      # additional_routes = optional(list(object({
      #   name = string

      #   address_prefixes = list(string)
      #   next_hop_type    = string
      #   next_hop_ip_address = optional(string, null)
      # })), [])


      # This subnet is dedicated to a specific Azure service. The delegation block specifies the service and actions that are allowed on this subnet.
      delegation = optional(object({
        name = string

        service_delegation = object({
          name    = string
          actions = optional(list(string), [])
        })
      }), null)

      nsg_rules = optional(map(object({
        name                       = string
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
      })), {})
    }))

  })
}

variable "admin_password" {
  description = "Admin password for the Windows virtual machines."
  type        = string
  sensitive   = true
}


# ##################################################################
#
#
# ------------------ FOR VIRTUAL MACHINE VARIABLES ------------------
#
#
# ##################################################################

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

    availability_set_id          = optional(string, null)
    proximity_placement_group_id = optional(string, null)
    dedicated_host_id            = optional(string, null)
    dedicated_host_group_id      = optional(string, null)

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
      caching                          = string
      storage_account_type             = string
      disk_size_gb                     = optional(number, null)
      name_suffix                      = optional(string, "osdisk")
      write_accelerator_enabled        = optional(bool, null)
      disk_encryption_set_id           = optional(string, null)
      secure_vm_disk_encryption_set_id = optional(string, null)
      security_encryption_type         = optional(string, null)
    })

    nic = object({
      name_suffix                   = optional(string, "nic")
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


# ##################################################################
#
#
# ------------------ FOR APPLICATION GATEWAY VARIABLES ------------------
#
#
# ##################################################################

variable "app_gateway_pattern" {
  description = "Application Gateway configuration passed into the app_gateway module."

  type = object({
    name = string

    sku = object({
      name     = string
      tier     = string
      capacity = optional(number, null)
    })

    autoscale_configuration = optional(object({
      min_capacity = number
      max_capacity = optional(number, null)
    }), null)

    zones = optional(list(string), null)

    public_ip = object({
      name                    = string
      allocation_method       = optional(string, "Static")
      sku                     = optional(string, "Standard")
      sku_tier                = optional(string, "Regional")
      domain_name_label       = optional(string, null)
      idle_timeout_in_minutes = optional(number, 4)
    })

    gateway_ip_configuration = object({
      name = optional(string, "appGatewayIpConfig")
    })

    frontend_ip_configuration = object({
      name                          = optional(string, "appGatewayFrontendIp")
      private_ip_address            = optional(string, null)
      private_ip_address_allocation = optional(string, null)
    })

    frontend_ports = map(object({
      name = string
      port = number
    }))

    backend_address_pools = map(object({
      name         = string
      ip_addresses = optional(list(string), [])
      fqdns        = optional(list(string), [])
    }))

    backend_http_settings = map(object({
      name                                = string
      cookie_based_affinity               = optional(string, "Disabled")
      affinity_cookie_name                = optional(string, null)
      path                                = optional(string, null)
      port                                = number
      protocol                            = string
      request_timeout                     = optional(number, 30)
      host_name                           = optional(string, null)
      pick_host_name_from_backend_address = optional(bool, false)
      probe_name                          = optional(string, null)
      trusted_root_certificate_names      = optional(list(string), [])
    }))

    http_listeners = map(object({
      name                           = string
      frontend_ip_configuration_name = string
      frontend_port_name             = string
      protocol                       = string
      host_name                      = optional(string, null)
      host_names                     = optional(list(string), [])
      ssl_certificate_name           = optional(string, null)
      require_sni                    = optional(bool, false)
      firewall_policy_id             = optional(string, null)
    }))

    request_routing_rules = map(object({
      name                        = string
      rule_type                   = string
      priority                    = number
      http_listener_name          = string
      backend_address_pool_name   = optional(string, null)
      backend_http_settings_name  = optional(string, null)
      redirect_configuration_name = optional(string, null)
      url_path_map_name           = optional(string, null)
      rewrite_rule_set_name       = optional(string, null)
    }))

    probes = optional(map(object({
      name                                      = string
      protocol                                  = string
      path                                      = string
      interval                                  = optional(number, 30)
      timeout                                   = optional(number, 30)
      unhealthy_threshold                       = optional(number, 3)
      host                                      = optional(string, null)
      pick_host_name_from_backend_http_settings = optional(bool, false)
      minimum_servers                           = optional(number, 0)

      match = optional(object({
        body        = optional(string, null)
        status_code = list(string)
      }), null)
    })), {})

    ssl_certificates = optional(map(object({
      name                = string
      data                = optional(string, null)
      password            = optional(string, null)
      key_vault_secret_id = optional(string, null)
    })), {})

    trusted_root_certificates = optional(map(object({
      name                = string
      data                = optional(string, null)
      key_vault_secret_id = optional(string, null)
    })), {})

    redirect_configurations = optional(map(object({
      name                 = string
      redirect_type        = string
      target_listener_name = optional(string, null)
      target_url           = optional(string, null)
      include_path         = optional(bool, true)
      include_query_string = optional(bool, true)
    })), {})

    identity = optional(object({
      type         = string
      identity_ids = optional(list(string), null)
    }), null)

    waf_configuration = optional(object({
      enabled                  = bool
      firewall_mode            = string
      rule_set_type            = optional(string, "OWASP")
      rule_set_version         = string
      file_upload_limit_mb     = optional(number, null)
      max_request_body_size_kb = optional(number, null)
      request_body_check       = optional(bool, true)
    }), null)

    tags = optional(map(string), {})
  })
}

/* 
variable "app_gateway_pattern" {
  type = object({
    app_gateway_name  = string
    public_ip_name    = string
    domain_name_label = string




    frontend_port_name = string
    frontend_port      = number

    frontend_ip_config_name = string

    listener_name     = string
    listener_protocol = string


    backend_port               = number
    backend_pool_name          = string
    backend_http_settings_name = string


    # routing_rule_name  = string

    # frontend_ip_name   = string

  })
}


*/