


resource "azurerm_traffic_manager_profile" "traffic_manager" {
  name                = "${var.context["project"]}-traffic-manager"
  resource_group_name = var.resource_group_name
  profile_status      = "Enabled"
  #   traffic_routing_method = "Performance" # The traffic routing method for the Traffic Manager profile, "Performance" means that traffic will be routed to the endpoint with the lowest latency for the user. In this case, we will have only one endpoint, so it will always be the primary endpoint.
  traffic_routing_method = "Priority" # The traffic routing method for the Traffic Manager profile, "Priority" means that traffic will be routed to the endpoint with the highest priority (lowest number) that is healthy. In this case, we will have only one endpoint, so it will always be the primary endpoint.

  # The DNS name for the Traffic Manager profile, which will be used to access the application through the Traffic Manager. 
  # It must be unique within the Azure region.
  dns_config {
    # this is the relative name that will be used to create the fully qualified domain name (FQDN) for the Traffic Manager profile, which can be used to access it over the internet. The FQDN will be in the format <relative_name>.<region>.trafficmanager.net, so in this case it will be centralus-traffic-manager.centralus.trafficmanager.net.
    relative_name = lower("${var.context["project"]}-tm")
    ttl           = 30 # Time to live for DNS records, in seconds. You can adjust this value based on how quickly you want DNS changes to propagate.
  }

  # The monitor configuration for the Traffic Manager profile, which defines how the health of the endpoint is monitored.
  monitor_config {
    protocol = "HTTP"
    port     = 80
    path     = "/"
  }

  tags = var.context
}

resource "azurerm_traffic_manager_azure_endpoint" "appgw_endpoint" {
  for_each = var.app_gateway_endpoints

  name               = each.value.name
  profile_id         = azurerm_traffic_manager_profile.traffic_manager_profile.id
  target_resource_id = each.value.target_resource_id

  priority = each.value.priority
  weight   = each.value.weight
}


# resource "azurerm_traffic_manager_azure_endpoint" "appgw_endpoint" {
#   name               = "${var.context["project"]}-appgw-endpoint"
#   profile_id         = azurerm_traffic_manager_profile.traffic_manager.id
#   target_resource_id = var.app_gateway_public_ip_id 
#    # The priority of the endpoint, which is used when the Traffic Manager profile's routing method is set to "Priority". 
#   # The endpoint with the lowest priority number will be the primary endpoint that receives traffic. 
#   # In this case, since we have only one endpoint, we will set its priority to 1.
#   priority = 1
#   # The weight of the endpoint, which is used when the Traffic Manager profile's routing method is set to "Weighted". 
#   # The Traffic Manager will distribute traffic to endpoints based on their weights.
#   #   weight             = 100 
# }