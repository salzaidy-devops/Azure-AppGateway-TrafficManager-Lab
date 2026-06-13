output "traffic_manager_details" {
  value = {
    profile_id              = azurerm_traffic_manager_profile.traffic_manager.id
    profile_name            = azurerm_traffic_manager_profile.traffic_manager.name
    resource_group_name     = azurerm_traffic_manager_profile.traffic_manager.resource_group_name
    traffic_routing_method  = azurerm_traffic_manager_profile.traffic_manager.traffic_routing_method

    dns_name                = azurerm_traffic_manager_profile.traffic_manager.dns_config[0].relative_name
    fqdn                    = azurerm_traffic_manager_profile.traffic_manager.fqdn
    ttl                     = azurerm_traffic_manager_profile.traffic_manager.dns_config[0].ttl

    monitor_protocol        = azurerm_traffic_manager_profile.traffic_manager.monitor_config[0].protocol
    monitor_port            = azurerm_traffic_manager_profile.traffic_manager.monitor_config[0].port
    monitor_path            = azurerm_traffic_manager_profile.traffic_manager.monitor_config[0].path

    endpoint_id             = azurerm_traffic_manager_azure_endpoint.appgw_endpoint.id
    endpoint_name           = azurerm_traffic_manager_azure_endpoint.appgw_endpoint.name
    endpoint_target_id      = azurerm_traffic_manager_azure_endpoint.appgw_endpoint.target_resource_id
    endpoint_weight         = azurerm_traffic_manager_azure_endpoint.appgw_endpoint.weight
    endpoint_enabled        = azurerm_traffic_manager_azure_endpoint.appgw_endpoint.enabled
  }
}

output "traffic_manager_config" {
  value = {
    dns_config     = azurerm_traffic_manager_profile.traffic_manager.dns_config
    monitor_config = azurerm_traffic_manager_profile.traffic_manager.monitor_config
  }
}


output "traffic_manager_endpoints" {
  value = {
    for key, endpoint in azurerm_traffic_manager_azure_endpoint.appgw_endpoint :
    key => {
      id                 = endpoint.id
      name               = endpoint.name
      target_resource_id = endpoint.target_resource_id
      priority           = endpoint.priority
      weight             = endpoint.weight
      enabled            = endpoint.enabled
    }
  }
}