locals {
  merged_tags = merge(
    var.context,
    var.app_gateway_pattern.tags
  )

  backend_address_pools = {
    for pool_key, pool in var.app_gateway_pattern.backend_address_pools :
    pool_key => merge(pool, {
      ip_addresses = length(pool.ip_addresses) > 0 ? pool.ip_addresses : var.backend_private_ip_addresses
    })
  }
}

resource "azurerm_public_ip" "this" {
  name                = var.app_gateway_pattern.public_ip.name
  resource_group_name = var.resource_group_name
  location            = var.location

  allocation_method       = var.app_gateway_pattern.public_ip.allocation_method
  sku                     = var.app_gateway_pattern.public_ip.sku
  sku_tier                = var.app_gateway_pattern.public_ip.sku_tier
  domain_name_label       = var.app_gateway_pattern.public_ip.domain_name_label
  idle_timeout_in_minutes = var.app_gateway_pattern.public_ip.idle_timeout_in_minutes
  zones                   = var.app_gateway_pattern.zones

  tags = local.merged_tags
}

resource "azurerm_application_gateway" "this" {
  name                = var.app_gateway_pattern.name
  resource_group_name = var.resource_group_name
  location            = var.location
  zones               = var.app_gateway_pattern.zones

  sku {
    name     = var.app_gateway_pattern.sku.name
    tier     = var.app_gateway_pattern.sku.tier
    capacity = var.app_gateway_pattern.sku.capacity
  }

  dynamic "autoscale_configuration" {
    for_each = var.app_gateway_pattern.autoscale_configuration == null ? [] : [var.app_gateway_pattern.autoscale_configuration]

    content {
      min_capacity = autoscale_configuration.value.min_capacity
      max_capacity = autoscale_configuration.value.max_capacity
    }
  }

  gateway_ip_configuration {
    name      = var.app_gateway_pattern.gateway_ip_configuration.name
    subnet_id = var.app_gateway_subnet_id
  }

  frontend_ip_configuration {
    name                 = var.app_gateway_pattern.frontend_ip_configuration.name
    public_ip_address_id = azurerm_public_ip.this.id

    private_ip_address            = var.app_gateway_pattern.frontend_ip_configuration.private_ip_address
    private_ip_address_allocation = var.app_gateway_pattern.frontend_ip_configuration.private_ip_address_allocation
  }

  dynamic "frontend_port" {
    for_each = var.app_gateway_pattern.frontend_ports

    content {
      name = frontend_port.value.name
      port = frontend_port.value.port
    }
  }

  dynamic "backend_address_pool" {
    for_each = local.backend_address_pools

    content {
      name         = backend_address_pool.value.name
      ip_addresses = backend_address_pool.value.ip_addresses
      fqdns        = backend_address_pool.value.fqdns
    }
  }

  dynamic "probe" {
    for_each = var.app_gateway_pattern.probes

    content {
      name                                      = probe.value.name
      protocol                                  = probe.value.protocol
      path                                      = probe.value.path
      interval                                  = probe.value.interval
      timeout                                   = probe.value.timeout
      unhealthy_threshold                       = probe.value.unhealthy_threshold
      host                                      = probe.value.host
      pick_host_name_from_backend_http_settings = probe.value.pick_host_name_from_backend_http_settings
      minimum_servers                           = probe.value.minimum_servers

      dynamic "match" {
        for_each = probe.value.match == null ? [] : [probe.value.match]

        content {
          body        = match.value.body
          status_code = match.value.status_code
        }
      }
    }
  }

  dynamic "backend_http_settings" {
    for_each = var.app_gateway_pattern.backend_http_settings

    content {
      name                                = backend_http_settings.value.name
      cookie_based_affinity               = backend_http_settings.value.cookie_based_affinity
      affinity_cookie_name                = backend_http_settings.value.affinity_cookie_name
      path                                = backend_http_settings.value.path
      port                                = backend_http_settings.value.port
      protocol                            = backend_http_settings.value.protocol
      request_timeout                     = backend_http_settings.value.request_timeout
      host_name                           = backend_http_settings.value.host_name
      pick_host_name_from_backend_address = backend_http_settings.value.pick_host_name_from_backend_address
      probe_name                          = backend_http_settings.value.probe_name
      trusted_root_certificate_names      = backend_http_settings.value.trusted_root_certificate_names
    }
  }

  dynamic "ssl_certificate" {
    for_each = var.app_gateway_pattern.ssl_certificates

    content {
      name                = ssl_certificate.value.name
      data                = ssl_certificate.value.data
      password            = ssl_certificate.value.password
      key_vault_secret_id = ssl_certificate.value.key_vault_secret_id
    }
  }

  dynamic "trusted_root_certificate" {
    for_each = var.app_gateway_pattern.trusted_root_certificates

    content {
      name                = trusted_root_certificate.value.name
      data                = trusted_root_certificate.value.data
      key_vault_secret_id = trusted_root_certificate.value.key_vault_secret_id
    }
  }

  dynamic "http_listener" {
    for_each = var.app_gateway_pattern.http_listeners

    content {
      name                           = http_listener.value.name
      frontend_ip_configuration_name = http_listener.value.frontend_ip_configuration_name
      frontend_port_name             = http_listener.value.frontend_port_name
      protocol                       = http_listener.value.protocol
      host_name                      = http_listener.value.host_name
      host_names                     = http_listener.value.host_names
      ssl_certificate_name           = http_listener.value.ssl_certificate_name
      require_sni                    = http_listener.value.require_sni
      firewall_policy_id             = http_listener.value.firewall_policy_id
    }
  }

  dynamic "redirect_configuration" {
    for_each = var.app_gateway_pattern.redirect_configurations

    content {
      name                 = redirect_configuration.value.name
      redirect_type        = redirect_configuration.value.redirect_type
      target_listener_name = redirect_configuration.value.target_listener_name
      target_url           = redirect_configuration.value.target_url
      include_path         = redirect_configuration.value.include_path
      include_query_string = redirect_configuration.value.include_query_string
    }
  }

  dynamic "request_routing_rule" {
    for_each = var.app_gateway_pattern.request_routing_rules

    content {
      name                        = request_routing_rule.value.name
      rule_type                   = request_routing_rule.value.rule_type
      priority                    = request_routing_rule.value.priority
      http_listener_name          = request_routing_rule.value.http_listener_name
      backend_address_pool_name   = request_routing_rule.value.backend_address_pool_name
      backend_http_settings_name  = request_routing_rule.value.backend_http_settings_name
      redirect_configuration_name = request_routing_rule.value.redirect_configuration_name
      url_path_map_name           = request_routing_rule.value.url_path_map_name
      rewrite_rule_set_name       = request_routing_rule.value.rewrite_rule_set_name
    }
  }

  dynamic "identity" {
    for_each = var.app_gateway_pattern.identity == null ? [] : [var.app_gateway_pattern.identity]

    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }

  dynamic "waf_configuration" {
    for_each = var.app_gateway_pattern.waf_configuration == null ? [] : [var.app_gateway_pattern.waf_configuration]

    content {
      enabled                  = waf_configuration.value.enabled
      firewall_mode            = waf_configuration.value.firewall_mode
      rule_set_type            = waf_configuration.value.rule_set_type
      rule_set_version         = waf_configuration.value.rule_set_version
      file_upload_limit_mb     = waf_configuration.value.file_upload_limit_mb
      max_request_body_size_kb = waf_configuration.value.max_request_body_size_kb
      request_body_check       = waf_configuration.value.request_body_check
    }
  }

  tags = local.merged_tags
}

/* 
resource "azurerm_public_ip" "app_gateway_public_ip" {
  name                = var.app_gateway_pattern.public_ip_name
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"   # Static allocation means the public IP address will remain the same until you delete it, which is important for the Application Gateway to have a consistent IP address.
  sku                 = "Standard" # The SKU of the public IP, for Application Gateway, it is recommended to use "Standard" SKU which provides better performance and features compared to "Basic" SKU.

  domain_name_label = lower("${var.context.project}-${var.app_gateway_pattern.domain_name_label}") # The domain name label for the public IP, which will be used to create a fully qualified domain name (FQDN) for the Application Gateway. It must be unique within the Azure region.

  tags = var.context
}




resource "azurerm_application_gateway" "app_gateway" {
  name                = var.app_gateway_pattern.app_gateway_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku {
    name     = "Standard_v2" # The SKU of the Application Gateway, "Standard_v2" is recommended for production workloads as it provides better performance and features compared to "Standard" SKU.
    tier     = "Standard_v2"
    capacity = 1 # The number of instances for the Application Gateway, you can increase this number for higher availability and performance, but for this example, we will use 1 instance.
  }

  gateway_ip_configuration {
    name      = "${var.app_gateway_pattern.app_gateway_name}-ip-config"
    subnet_id = var.app_gateway_subnet_id # The Application Gateway must be deployed in its own subnet, so we will use the app_gateway_subnet that we created earlier.
  }

  # frontend port = the external port exposed by the Application Gateway.
  frontend_port {
    name = var.app_gateway_pattern.frontend_port_name
    # name = "http-port"
    # The port on which the Application Gateway will listen for incoming traffic, 
    #we will use port 80 for HTTP traffic.
    # You can also add another frontend port for HTTPS traffic like this:
    # name = "https-port" -- port = 443
    # because port 80 is the default Hypertext Transfer Protocol (HTTP) port.
  # If you use 443, then the Application Gateway listens for Hypertext Transfer Protocol Secure (HTTPS):
    port = var.app_gateway_pattern.frontend_port 
  }

  # frontend_ip_configuration = "private"

  frontend_ip_configuration {
    name                 = var.app_gateway_pattern.frontend_ip_config_name
    public_ip_address_id = azurerm_public_ip.app_gateway_public_ip.id # The frontend IP configuration of the Application Gateway will be associated with the public IP address we created earlier.
  }

  http_listener {
    name                           = var.app_gateway_pattern.listener_name
    frontend_ip_configuration_name = var.app_gateway_pattern.frontend_ip_config_name # The HTTP listener will use the frontend IP configuration we defined earlier.
    frontend_port_name             = var.app_gateway_pattern.frontend_port_name                                     # The HTTP listener will listen on the frontend port we defined earlier.
    protocol                       = var.app_gateway_pattern.listener_protocol                                             # The protocol for the HTTP listener, which is HTTP in this case.
  }


  backend_address_pool {
    name = var.app_gateway_pattern.backend_pool_name
     # The backend address pool will contain the private IP addresses of the VMs that we want to route traffic to. 
    # We will pass these IP addresses as a variable to the module.
    ip_addresses = var.backend_private_ips
  }

  backend_http_settings {
    name                  = var.app_gateway_pattern.backend_http_settings_name
    cookie_based_affinity = "Disabled" # Cookie-based affinity is used to ensure that a user's session is always directed to the same backend server. For this example, we will disable it.
    port                  = var.app_gateway_pattern.backend_port         # The port on which the backend servers (VMs) are listening, which is port 80 since we installed IIS on the VMs.
    protocol              = "Http"     # The protocol used for communication between the Application Gateway and the backend servers, which is HTTP in this case.
    request_timeout       = 20         # The timeout for requests to the backend servers, in seconds. You can adjust this value based on your application's needs.
  }



  request_routing_rule {
    name                       = "routingRule"
    priority                   = 100                   # Priority of the routing rule (lower number means higher priority), this is important when you have multiple routing rules to determine which rule takes precedence.
    rule_type                  = "Basic"               # The type of routing rule, "Basic" means that the rule will route traffic based on the HTTP listener and backend pool without any additional conditions.
    http_listener_name         = var.app_gateway_pattern.listener_name        # The routing rule will use the HTTP listener we defined earlier.
    backend_address_pool_name  = var.app_gateway_pattern.backend_pool_name     # The routing rule will route traffic to the backend address pool we defined earlier.
    backend_http_settings_name = var.app_gateway_pattern.backend_http_settings_name # The routing rule will use the backend HTTP settings we defined earlier for communication with the backend servers.
  }

  tags = var.context
}
*/