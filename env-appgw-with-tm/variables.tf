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
variable "vnet_pattern" {
  type = object({
    vnet_name     = string
    address_space = list(string)

    subnets = map(object({
      name             = string
      address_prefixes = list(string)
    }))
  })
}


variable "virtual_machines" {
  type = map(object({
    hostname       = string
    vm_size        = string
    admin_username = string
    admin_password = string
  }))

#   sensitive = true
}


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



variable "traffic_manager_pattern" {
  type = object({
    traffic_manager_name = string
    traffic_routing_method = string
    traffic_manager_profile_status = optional(string)

    traffic_manager_dns_config = optional(object({
      relative_name = string
      ttl           = number
    }))

    traffic_manager_monitor_config = optional(object({
      protocol = string
      port     = number
      path     = string
    }))

    # endpoints = optional(list(object({
    #   name               = string
    #   target_resource_id = string
    #   priority           = number
    #   weight             = number
    # })))
  })
}