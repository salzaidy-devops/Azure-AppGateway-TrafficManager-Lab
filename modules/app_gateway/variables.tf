


variable "context" {
  description = "Common tags/context applied to resources."
  type        = map(string)
  default     = {}
}

variable "resource_group_name" {
  description = "Resource group name where the Application Gateway will be created."
  type        = string
}

variable "location" {
  description = "Azure region where the Application Gateway will be created."
  type        = string
}

variable "app_gateway_subnet_id" {
  description = "Subnet ID dedicated to Application Gateway."
  type        = string
}

variable "backend_private_ip_addresses" {
  description = "Private IP addresses of backend VMs."
  type        = list(string)
  default     = []
}



variable "app_gateway_pattern" {
  description = "Application Gateway configuration pattern."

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
      name                       = string
      rule_type                  = string
      priority                   = number
      http_listener_name         = string
      backend_address_pool_name  = optional(string, null)
      backend_http_settings_name = optional(string, null)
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
    app_gateway_name = string
    public_ip_name = string
    domain_name_label = string

    

    
    frontend_port_name = string
    frontend_port  = number

    frontend_ip_config_name = string

    listener_name      = string
    listener_protocol  = string
    

    backend_port   = number
    backend_pool_name  = string
    backend_http_settings_name = string

    
    # routing_rule_name  = string
    
    # frontend_ip_name   = string

  })
}

*/ 