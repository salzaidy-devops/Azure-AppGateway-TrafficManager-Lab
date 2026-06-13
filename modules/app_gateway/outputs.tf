

output "application_gateway" {
  description = "Clean Application Gateway object with useful fields."
  value = {
    id                  = azurerm_application_gateway.this.id
    name                = azurerm_application_gateway.this.name
    location            = azurerm_application_gateway.this.location
    resource_group_name = azurerm_application_gateway.this.resource_group_name
    zones               = azurerm_application_gateway.this.zones
    tags                = azurerm_application_gateway.this.tags

    sku                     = azurerm_application_gateway.this.sku
    autoscale_configuration = azurerm_application_gateway.this.autoscale_configuration

    gateway_ip_configuration = azurerm_application_gateway.this.gateway_ip_configuration
    frontend_ip_configuration = azurerm_application_gateway.this.frontend_ip_configuration
    frontend_port             = azurerm_application_gateway.this.frontend_port

    backend_address_pool  = azurerm_application_gateway.this.backend_address_pool
    backend_http_settings = azurerm_application_gateway.this.backend_http_settings

    http_listener        = azurerm_application_gateway.this.http_listener
    request_routing_rule = azurerm_application_gateway.this.request_routing_rule
    probe                = azurerm_application_gateway.this.probe

    ssl_certificate          = azurerm_application_gateway.this.ssl_certificate
    trusted_root_certificate = azurerm_application_gateway.this.trusted_root_certificate
    redirect_configuration   = azurerm_application_gateway.this.redirect_configuration

    identity          = azurerm_application_gateway.this.identity
    waf_configuration = azurerm_application_gateway.this.waf_configuration
  }
  sensitive = true
}

output "application_gateway_id" {
  description = "Application Gateway ID."
  value       = azurerm_application_gateway.this.id
}

output "application_gateway_name" {
  description = "Application Gateway name."
  value       = azurerm_application_gateway.this.name
}

output "application_gateway_location" {
  description = "Application Gateway Azure region."
  value       = azurerm_application_gateway.this.location
}

output "application_gateway_resource_group_name" {
  description = "Application Gateway resource group name."
  value       = azurerm_application_gateway.this.resource_group_name
}

output "application_gateway_zones" {
  description = "Application Gateway availability zones."
  value       = azurerm_application_gateway.this.zones
}

output "application_gateway_tags" {
  description = "Application Gateway tags."
  value       = azurerm_application_gateway.this.tags
}

output "application_gateway_sku" {
  description = "Application Gateway SKU block."
  value       = azurerm_application_gateway.this.sku
}

output "application_gateway_sku_name" {
  description = "Application Gateway SKU name."
  value       = azurerm_application_gateway.this.sku[0].name
}

output "application_gateway_sku_tier" {
  description = "Application Gateway SKU tier."
  value       = azurerm_application_gateway.this.sku[0].tier
}

output "application_gateway_sku_capacity" {
  description = "Application Gateway SKU capacity."
  value       = try(azurerm_application_gateway.this.sku[0].capacity, null)
}

output "application_gateway_autoscale_configuration" {
  description = "Application Gateway autoscale configuration."
  value       = azurerm_application_gateway.this.autoscale_configuration
}

output "gateway_ip_configurations" {
  description = "Application Gateway gateway IP configuration blocks."
  value       = azurerm_application_gateway.this.gateway_ip_configuration
}

output "gateway_ip_configuration_names" {
  description = "Gateway IP configuration names."
  value = [
    for config in azurerm_application_gateway.this.gateway_ip_configuration :
    config.name
  ]
}

output "gateway_ip_configuration_subnet_ids" {
  description = "Gateway IP configuration subnet IDs."
  value = [
    for config in azurerm_application_gateway.this.gateway_ip_configuration :
    config.subnet_id
  ]
}

output "frontend_ip_configurations" {
  description = "Application Gateway frontend IP configuration blocks."
  value       = azurerm_application_gateway.this.frontend_ip_configuration
}

output "frontend_ip_configuration_names" {
  description = "Frontend IP configuration names."
  value = [
    for config in azurerm_application_gateway.this.frontend_ip_configuration :
    config.name
  ]
}

output "frontend_public_ip_address_ids" {
  description = "Frontend public IP address IDs."
  value = [
    for config in azurerm_application_gateway.this.frontend_ip_configuration :
    config.public_ip_address_id
  ]
}

output "frontend_private_ip_addresses" {
  description = "Frontend private IP addresses if configured."
  value = [
    for config in azurerm_application_gateway.this.frontend_ip_configuration :
    config.private_ip_address
  ]
}

output "frontend_private_ip_address_allocations" {
  description = "Frontend private IP address allocation methods."
  value = [
    for config in azurerm_application_gateway.this.frontend_ip_configuration :
    config.private_ip_address_allocation
  ]
}

output "frontend_ports" {
  description = "Application Gateway frontend port blocks."
  value       = azurerm_application_gateway.this.frontend_port
}

output "frontend_port_names" {
  description = "Frontend port names."
  value = [
    for port in azurerm_application_gateway.this.frontend_port :
    port.name
  ]
}

output "frontend_port_numbers" {
  description = "Frontend port numbers."
  value = {
    for port in azurerm_application_gateway.this.frontend_port :
    port.name => port.port
  }
}

output "backend_address_pools" {
  description = "Application Gateway backend address pool blocks."
  value       = azurerm_application_gateway.this.backend_address_pool
}

output "backend_address_pool_names" {
  description = "Backend address pool names."
  value = [
    for pool in azurerm_application_gateway.this.backend_address_pool :
    pool.name
  ]
}

output "backend_address_pool_ip_addresses" {
  description = "Backend address pool IP addresses by backend pool name."
  value = {
    for pool in azurerm_application_gateway.this.backend_address_pool :
    pool.name => pool.ip_addresses
  }
}

output "backend_address_pool_fqdns" {
  description = "Backend address pool FQDNs by backend pool name."
  value = {
    for pool in azurerm_application_gateway.this.backend_address_pool :
    pool.name => pool.fqdns
  }
}

output "backend_http_settings" {
  description = "Application Gateway backend HTTP settings blocks."
  value       = azurerm_application_gateway.this.backend_http_settings
}

output "backend_http_setting_names" {
  description = "Backend HTTP setting names."
  value = [
    for setting in azurerm_application_gateway.this.backend_http_settings :
    setting.name
  ]
}

output "backend_http_setting_ports" {
  description = "Backend HTTP setting ports by setting name."
  value = {
    for setting in azurerm_application_gateway.this.backend_http_settings :
    setting.name => setting.port
  }
}

output "backend_http_setting_protocols" {
  description = "Backend HTTP setting protocols by setting name."
  value = {
    for setting in azurerm_application_gateway.this.backend_http_settings :
    setting.name => setting.protocol
  }
}

output "backend_http_setting_cookie_based_affinity" {
  description = "Backend HTTP setting cookie based affinity values by setting name."
  value = {
    for setting in azurerm_application_gateway.this.backend_http_settings :
    setting.name => setting.cookie_based_affinity
  }
}

output "backend_http_setting_request_timeouts" {
  description = "Backend HTTP setting request timeout values by setting name."
  value = {
    for setting in azurerm_application_gateway.this.backend_http_settings :
    setting.name => setting.request_timeout
  }
}

output "backend_http_setting_probe_names" {
  description = "Probe names assigned to backend HTTP settings."
  value = {
    for setting in azurerm_application_gateway.this.backend_http_settings :
    setting.name => setting.probe_name
  }
}

output "http_listeners" {
  description = "Application Gateway HTTP listener blocks."
  value       = azurerm_application_gateway.this.http_listener
}

output "http_listener_names" {
  description = "HTTP listener names."
  value = [
    for listener in azurerm_application_gateway.this.http_listener :
    listener.name
  ]
}

output "http_listener_protocols" {
  description = "HTTP listener protocols by listener name."
  value = {
    for listener in azurerm_application_gateway.this.http_listener :
    listener.name => listener.protocol
  }
}

output "http_listener_host_names" {
  description = "HTTP listener host_name values by listener name."
  value = {
    for listener in azurerm_application_gateway.this.http_listener :
    listener.name => listener.host_name
  }
}

output "http_listener_host_names_list" {
  description = "HTTP listener host_names list values by listener name."
  value = {
    for listener in azurerm_application_gateway.this.http_listener :
    listener.name => listener.host_names
  }
}

output "http_listener_frontend_port_names" {
  description = "HTTP listener frontend port names by listener name."
  value = {
    for listener in azurerm_application_gateway.this.http_listener :
    listener.name => listener.frontend_port_name
  }
}

output "http_listener_frontend_ip_configuration_names" {
  description = "HTTP listener frontend IP configuration names by listener name."
  value = {
    for listener in azurerm_application_gateway.this.http_listener :
    listener.name => listener.frontend_ip_configuration_name
  }
}

output "request_routing_rules" {
  description = "Application Gateway request routing rule blocks."
  value       = azurerm_application_gateway.this.request_routing_rule
}

output "request_routing_rule_names" {
  description = "Request routing rule names."
  value = [
    for rule in azurerm_application_gateway.this.request_routing_rule :
    rule.name
  ]
}

output "request_routing_rule_priorities" {
  description = "Request routing rule priorities by rule name."
  value = {
    for rule in azurerm_application_gateway.this.request_routing_rule :
    rule.name => rule.priority
  }
}

output "request_routing_rule_types" {
  description = "Request routing rule types by rule name."
  value = {
    for rule in azurerm_application_gateway.this.request_routing_rule :
    rule.name => rule.rule_type
  }
}

output "request_routing_rule_listener_names" {
  description = "Listener names used by request routing rules."
  value = {
    for rule in azurerm_application_gateway.this.request_routing_rule :
    rule.name => rule.http_listener_name
  }
}

output "request_routing_rule_backend_pool_names" {
  description = "Backend pool names used by request routing rules."
  value = {
    for rule in azurerm_application_gateway.this.request_routing_rule :
    rule.name => rule.backend_address_pool_name
  }
}

output "request_routing_rule_backend_http_setting_names" {
  description = "Backend HTTP setting names used by request routing rules."
  value = {
    for rule in azurerm_application_gateway.this.request_routing_rule :
    rule.name => rule.backend_http_settings_name
  }
}

output "probes" {
  description = "Application Gateway probe blocks."
  value       = azurerm_application_gateway.this.probe
}

output "probe_names" {
  description = "Application Gateway probe names."
  value = [
    for probe in azurerm_application_gateway.this.probe :
    probe.name
  ]
}

output "probe_protocols" {
  description = "Probe protocols by probe name."
  value = {
    for probe in azurerm_application_gateway.this.probe :
    probe.name => probe.protocol
  }
}

output "probe_paths" {
  description = "Probe paths by probe name."
  value = {
    for probe in azurerm_application_gateway.this.probe :
    probe.name => probe.path
  }
}

output "probe_hosts" {
  description = "Probe hosts by probe name."
  value = {
    for probe in azurerm_application_gateway.this.probe :
    probe.name => probe.host
  }
}

output "probe_intervals" {
  description = "Probe intervals by probe name."
  value = {
    for probe in azurerm_application_gateway.this.probe :
    probe.name => probe.interval
  }
}

output "probe_timeouts" {
  description = "Probe timeouts by probe name."
  value = {
    for probe in azurerm_application_gateway.this.probe :
    probe.name => probe.timeout
  }
}

output "probe_unhealthy_thresholds" {
  description = "Probe unhealthy thresholds by probe name."
  value = {
    for probe in azurerm_application_gateway.this.probe :
    probe.name => probe.unhealthy_threshold
  }
}

output "ssl_certificates" {
  description = "Application Gateway SSL certificate blocks."
  value       = azurerm_application_gateway.this.ssl_certificate
  sensitive   = true
}

output "ssl_certificate_names" {
  description = "SSL certificate names."
  value = [
    for cert in azurerm_application_gateway.this.ssl_certificate :
    cert.name
  ]
}

output "trusted_root_certificates" {
  description = "Application Gateway trusted root certificate blocks."
  value       = azurerm_application_gateway.this.trusted_root_certificate
  sensitive   = true
}

output "trusted_root_certificate_names" {
  description = "Trusted root certificate names."
  value = [
    for cert in azurerm_application_gateway.this.trusted_root_certificate :
    cert.name
  ]
}

output "redirect_configurations" {
  description = "Application Gateway redirect configuration blocks."
  value       = azurerm_application_gateway.this.redirect_configuration
}

output "redirect_configuration_names" {
  description = "Redirect configuration names."
  value = [
    for redirect in azurerm_application_gateway.this.redirect_configuration :
    redirect.name
  ]
}

output "identity" {
  description = "Application Gateway managed identity block."
  value       = azurerm_application_gateway.this.identity
}

output "waf_configuration" {
  description = "Application Gateway WAF configuration block."
  value       = azurerm_application_gateway.this.waf_configuration
}

output "public_ip" {
  description = "Clean public IP object for the Application Gateway."
  value = {
    id                  = azurerm_public_ip.this.id
    name                = azurerm_public_ip.this.name
    location            = azurerm_public_ip.this.location
    resource_group_name = azurerm_public_ip.this.resource_group_name
    ip_address          = azurerm_public_ip.this.ip_address
    fqdn                = azurerm_public_ip.this.fqdn
    domain_name_label   = azurerm_public_ip.this.domain_name_label
    allocation_method   = azurerm_public_ip.this.allocation_method
    sku                 = azurerm_public_ip.this.sku
    sku_tier            = azurerm_public_ip.this.sku_tier
    zones               = azurerm_public_ip.this.zones
    tags                = azurerm_public_ip.this.tags
  }
}

output "public_ip_id" {
  description = "Application Gateway public IP resource ID."
  value       = azurerm_public_ip.this.id
}

output "public_ip_name" {
  description = "Application Gateway public IP name."
  value       = azurerm_public_ip.this.name
}

output "public_ip_address" {
  description = "Application Gateway public IP address."
  value       = azurerm_public_ip.this.ip_address
}

output "public_ip_fqdn" {
  description = "Application Gateway public IP FQDN."
  value       = azurerm_public_ip.this.fqdn
}

output "public_ip_domain_name_label" {
  description = "Application Gateway public IP domain name label."
  value       = azurerm_public_ip.this.domain_name_label
}

output "public_ip_allocation_method" {
  description = "Application Gateway public IP allocation method."
  value       = azurerm_public_ip.this.allocation_method
}

output "public_ip_sku" {
  description = "Application Gateway public IP SKU."
  value       = azurerm_public_ip.this.sku
}

output "public_ip_sku_tier" {
  description = "Application Gateway public IP SKU tier."
  value       = azurerm_public_ip.this.sku_tier
}

output "public_ip_zones" {
  description = "Application Gateway public IP zones."
  value       = azurerm_public_ip.this.zones
}

output "backend_private_ip_addresses" {
  description = "Backend private IP addresses passed into the Application Gateway module."
  value       = var.backend_private_ip_addresses
}

output "app_gateway_summary" {
  description = "Clean summary for learning, testing, and Traffic Manager integration."
  value = {
    application_gateway_id                  = azurerm_application_gateway.this.id
    application_gateway_name                = azurerm_application_gateway.this.name
    application_gateway_location            = azurerm_application_gateway.this.location
    application_gateway_resource_group_name = azurerm_application_gateway.this.resource_group_name

    sku_name     = azurerm_application_gateway.this.sku[0].name
    sku_tier     = azurerm_application_gateway.this.sku[0].tier
    sku_capacity = try(azurerm_application_gateway.this.sku[0].capacity, null)

    public_ip_id                = azurerm_public_ip.this.id
    public_ip_name              = azurerm_public_ip.this.name
    public_ip_address           = azurerm_public_ip.this.ip_address
    public_ip_fqdn              = azurerm_public_ip.this.fqdn
    public_ip_domain_name_label = azurerm_public_ip.this.domain_name_label

    gateway_subnet_ids = [
      for config in azurerm_application_gateway.this.gateway_ip_configuration :
      config.subnet_id
    ]

    frontend_ports = {
      for port in azurerm_application_gateway.this.frontend_port :
      port.name => port.port
    }

    backend_pool_ip_addresses = {
      for pool in azurerm_application_gateway.this.backend_address_pool :
      pool.name => pool.ip_addresses
    }

    backend_pool_fqdns = {
      for pool in azurerm_application_gateway.this.backend_address_pool :
      pool.name => pool.fqdns
    }

    backend_http_settings = {
      for setting in azurerm_application_gateway.this.backend_http_settings :
      setting.name => {
        protocol        = setting.protocol
        port            = setting.port
        request_timeout = setting.request_timeout
        probe_name      = setting.probe_name
      }
    }

    listeners = {
      for listener in azurerm_application_gateway.this.http_listener :
      listener.name => {
        protocol                       = listener.protocol
        host_name                      = listener.host_name
        host_names                     = listener.host_names
        frontend_ip_configuration_name = listener.frontend_ip_configuration_name
        frontend_port_name             = listener.frontend_port_name
      }
    }

    request_routing_rules = {
      for rule in azurerm_application_gateway.this.request_routing_rule :
      rule.name => {
        priority                    = rule.priority
        rule_type                   = rule.rule_type
        http_listener_name          = rule.http_listener_name
        backend_address_pool_name   = rule.backend_address_pool_name
        backend_http_settings_name  = rule.backend_http_settings_name
        redirect_configuration_name = rule.redirect_configuration_name
      }
    }

    probes = {
      for probe in azurerm_application_gateway.this.probe :
      probe.name => {
        protocol            = probe.protocol
        path                = probe.path
        host                = probe.host
        interval            = probe.interval
        timeout             = probe.timeout
        unhealthy_threshold = probe.unhealthy_threshold
      }
    }

    backend_private_ip_addresses = var.backend_private_ip_addresses
  }
}