# output "resource_group_name" {
#   value = azurerm_resource_group.vm_rg.name
# }

# output "location" {
#   value = azurerm_resource_group.vm_rg.location
# }

# ##################################################################
#
#
# ------------------ FOR NETWORK OUTPUTS ------------------
#
#
# ##################################################################

/*
output "network_all" {
  description = "Everything created by the network module."
  value       = module.network
}

output "vnet" {
  description = "Full virtual network object."
  value       = module.network.vnet
}

output "subnets" {
  description = "Full subnet objects."
  value       = module.network.subnets
}

output "subnet_ids" {
  description = "Subnet IDs."
  value       = module.network.subnet_ids
}

output "vm_subnet_id" {
  description = "VM subnet ID."
  value       = module.network.vm_subnet_id
}

output "app_gateway_subnet_id" {
  description = "Application Gateway subnet ID."
  value       = module.network.app_gateway_subnet_id
}

# ##################################################################
#
#
# ------------------ FOR VIRTUAL MACHINE OUTPUTS ------------------
#
#
# ##################################################################



output "compute_all" {
  description = "All outputs from the compute module."
  value       = module.compute
  sensitive   = true
}

output "compute_summary" {
  description = "Clean summary of compute resources."
  value       = module.compute.compute_summary
}

output "virtual_machines" {
  description = "Full Windows virtual machine objects."
  value       = module.compute.virtual_machines
  sensitive   = true
}

output "vm_ids" {
  description = "Windows virtual machine IDs."
  value       = module.compute.virtual_machine_ids
}

output "vm_names" {
  description = "Windows virtual machine names."
  value       = module.compute.virtual_machine_names
}

output "vm_computer_names" {
  description = "Windows computer names."
  value       = module.compute.virtual_machine_computer_names
}

output "vm_locations" {
  description = "Windows virtual machine locations."
  value       = module.compute.virtual_machine_locations
}

output "vm_resource_group_names" {
  description = "Windows virtual machine resource group names."
  value       = module.compute.virtual_machine_resource_group_names
}

output "vm_sizes" {
  description = "Windows virtual machine sizes."
  value       = module.compute.virtual_machine_sizes
}

output "vm_zones" {
  description = "Windows virtual machine zones."
  value       = module.compute.virtual_machine_zones
}

output "vm_admin_usernames" {
  description = "Windows virtual machine admin usernames."
  value       = module.compute.virtual_machine_admin_usernames
  sensitive   = true
}

output "vm_private_ip_addresses" {
  description = "Windows virtual machine private IP addresses."
  value       = module.compute.virtual_machine_private_ip_addresses
}

output "vm_private_ip_addresses_list" {
  description = "List of VM private IP addresses, useful for Application Gateway backend pool."
  value       = module.compute.virtual_machine_private_ip_addresses_list
}

output "vm_identity" {
  description = "Windows virtual machine managed identity information."
  value       = module.compute.virtual_machine_identity
}

output "vm_os_disks" {
  description = "Windows virtual machine operating system disks."
  value       = module.compute.virtual_machine_os_disks
}

output "vm_source_image_references" {
  description = "Windows virtual machine source image references."
  value       = module.compute.virtual_machine_source_image_references
}

output "vm_network_interface_ids" {
  description = "Network interface IDs attached to each Windows virtual machine."
  value       = module.compute.virtual_machine_network_interface_ids
}

output "vm_tags" {
  description = "Tags applied to Windows virtual machines."
  value       = module.compute.virtual_machine_tags
}

output "network_interfaces" {
  description = "Full network interface objects."
  value       = module.compute.network_interfaces
}

output "network_interface_ids" {
  description = "Network interface IDs."
  value       = module.compute.network_interface_ids
}

output "network_interface_names" {
  description = "Network interface names."
  value       = module.compute.network_interface_names
}

output "network_interface_private_ip_addresses" {
  description = "Network interface private IP addresses."
  value       = module.compute.network_interface_private_ip_addresses
}

output "network_interface_private_ip_addresses_list" {
  description = "List of network interface private IP addresses."
  value       = module.compute.network_interface_private_ip_addresses_list
}

output "network_interface_mac_addresses" {
  description = "Network interface MAC addresses."
  value       = module.compute.network_interface_mac_addresses
}

output "network_interface_virtual_machine_ids" {
  description = "Virtual machine IDs associated with each network interface."
  value       = module.compute.network_interface_virtual_machine_ids
}

output "network_interface_ip_configurations" {
  description = "Network interface IP configurations."
  value       = module.compute.network_interface_ip_configurations
}

output "network_interface_applied_dns_servers" {
  description = "Applied DNS servers on each network interface."
  value       = module.compute.network_interface_applied_dns_servers
}

output "network_interface_internal_domain_name_suffix" {
  description = "Internal domain name suffix for each network interface."
  value       = module.compute.network_interface_internal_domain_name_suffix
}

output "network_interface_tags" {
  description = "Tags applied to network interfaces."
  value       = module.compute.network_interface_tags
}

output "public_ips" {
  description = "Full public IP objects."
  value       = module.compute.public_ips
}

output "public_ip_ids" {
  description = "Public IP IDs."
  value       = module.compute.public_ip_ids
}

output "public_ip_names" {
  description = "Public IP names."
  value       = module.compute.public_ip_names
}

output "public_ip_addresses" {
  description = "Public IP addresses."
  value       = module.compute.public_ip_addresses
}

output "public_ip_fqdns" {
  description = "Public IP fully qualified domain names."
  value       = module.compute.public_ip_fqdns
}

output "public_ip_domain_name_labels" {
  description = "Public IP domain name labels."
  value       = module.compute.public_ip_domain_name_labels
}

output "public_ip_tags" {
  description = "Tags applied to public IPs."
  value       = module.compute.public_ip_tags
}

output "data_disks" {
  description = "Full managed data disk objects."
  value       = module.compute.data_disks
}

output "data_disk_ids" {
  description = "Managed data disk IDs."
  value       = module.compute.data_disk_ids
}

output "data_disk_names" {
  description = "Managed data disk names."
  value       = module.compute.data_disk_names
}

output "data_disk_sizes_gb" {
  description = "Managed data disk sizes in GB."
  value       = module.compute.data_disk_sizes_gb
}

output "data_disk_storage_account_types" {
  description = "Managed data disk storage account types."
  value       = module.compute.data_disk_storage_account_types
}

output "data_disk_zones" {
  description = "Managed data disk zones."
  value       = module.compute.data_disk_zones
}

output "data_disk_tags" {
  description = "Tags applied to managed data disks."
  value       = module.compute.data_disk_tags
}

output "data_disk_attachments" {
  description = "Full data disk attachment objects."
  value       = module.compute.data_disk_attachments
}

output "data_disk_attachment_ids" {
  description = "Data disk attachment IDs."
  value       = module.compute.data_disk_attachment_ids
}

output "data_disk_attachment_luns" {
  description = "Data disk attachment logical unit numbers."
  value       = module.compute.data_disk_attachment_luns
}

output "data_disk_attachment_caching" {
  description = "Data disk attachment caching settings."
  value       = module.compute.data_disk_attachment_caching
}

output "extensions" {
  description = "Full virtual machine extension objects."
  value       = module.compute.extensions
  sensitive   = true
}

output "extension_ids" {
  description = "Virtual machine extension IDs."
  value       = module.compute.extension_ids
}

output "extension_names" {
  description = "Virtual machine extension names."
  value       = module.compute.extension_names
}

output "extension_types" {
  description = "Virtual machine extension types."
  value       = module.compute.extension_types
}

output "extension_publishers" {
  description = "Virtual machine extension publishers."
  value       = module.compute.extension_publishers
}

output "extension_type_handler_versions" {
  description = "Virtual machine extension type handler versions."
  value       = module.compute.extension_type_handler_versions
}

output "shutdown_schedules" {
  description = "Full shutdown schedule objects."
  value       = module.compute.shutdown_schedules
}

output "shutdown_schedule_ids" {
  description = "Shutdown schedule IDs."
  value       = module.compute.shutdown_schedule_ids
}

output "shutdown_schedule_daily_recurrence_times" {
  description = "Shutdown schedule daily recurrence times."
  value       = module.compute.shutdown_schedule_daily_recurrence_times
}

output "shutdown_schedule_timezones" {
  description = "Shutdown schedule time zones."
  value       = module.compute.shutdown_schedule_timezones
}

output "gallery_application_assignments" {
  description = "Full gallery application assignment objects."
  value       = module.compute.gallery_application_assignments
}

output "gallery_application_assignment_ids" {
  description = "Gallery application assignment IDs."
  value       = module.compute.gallery_application_assignment_ids
}

output "gallery_application_version_ids" {
  description = "Gallery application version IDs assigned to VMs."
  value       = module.compute.gallery_application_version_ids
}



# ##################################################################
#
#
# ------------------ FOR APPLICATION GATEWAY OUTPUTS ------------------
#
#
# ##################################################################



output "app_gateway_all" {
  description = "All detailed Application Gateway module outputs."
  value       = module.app_gateway
  sensitive   = true
}

output "app_gateway_summary" {
  description = "Clean Application Gateway summary."
  value       = module.app_gateway.app_gateway_summary
}

output "application_gateway" {
  description = "Clean Application Gateway object."
  value       = module.app_gateway.application_gateway
  sensitive   = true
}

output "application_gateway_id" {
  description = "Application Gateway ID."
  value       = module.app_gateway.application_gateway_id
}

output "application_gateway_name" {
  description = "Application Gateway name."
  value       = module.app_gateway.application_gateway_name
}

output "application_gateway_location" {
  description = "Application Gateway location."
  value       = module.app_gateway.application_gateway_location
}

output "application_gateway_resource_group_name" {
  description = "Application Gateway resource group name."
  value       = module.app_gateway.application_gateway_resource_group_name
}

output "application_gateway_zones" {
  description = "Application Gateway availability zones."
  value       = module.app_gateway.application_gateway_zones
}

output "application_gateway_tags" {
  description = "Application Gateway tags."
  value       = module.app_gateway.application_gateway_tags
}

output "application_gateway_sku" {
  description = "Application Gateway SKU block."
  value       = module.app_gateway.application_gateway_sku
}

output "application_gateway_sku_name" {
  description = "Application Gateway SKU name."
  value       = module.app_gateway.application_gateway_sku_name
}

output "application_gateway_sku_tier" {
  description = "Application Gateway SKU tier."
  value       = module.app_gateway.application_gateway_sku_tier
}

output "application_gateway_sku_capacity" {
  description = "Application Gateway SKU capacity."
  value       = module.app_gateway.application_gateway_sku_capacity
}

output "application_gateway_autoscale_configuration" {
  description = "Application Gateway autoscale configuration."
  value       = module.app_gateway.application_gateway_autoscale_configuration
}

output "gateway_ip_configurations" {
  description = "Application Gateway gateway IP configurations."
  value       = module.app_gateway.gateway_ip_configurations
}

output "gateway_ip_configuration_names" {
  description = "Gateway IP configuration names."
  value       = module.app_gateway.gateway_ip_configuration_names
}

output "gateway_ip_configuration_subnet_ids" {
  description = "Gateway IP configuration subnet IDs."
  value       = module.app_gateway.gateway_ip_configuration_subnet_ids
}

output "frontend_ip_configurations" {
  description = "Application Gateway frontend IP configurations."
  value       = module.app_gateway.frontend_ip_configurations
}

output "frontend_ip_configuration_names" {
  description = "Frontend IP configuration names."
  value       = module.app_gateway.frontend_ip_configuration_names
}

output "frontend_public_ip_address_ids" {
  description = "Frontend public IP address IDs."
  value       = module.app_gateway.frontend_public_ip_address_ids
}

output "frontend_private_ip_addresses" {
  description = "Frontend private IP addresses."
  value       = module.app_gateway.frontend_private_ip_addresses
}

output "frontend_private_ip_address_allocations" {
  description = "Frontend private IP allocation methods."
  value       = module.app_gateway.frontend_private_ip_address_allocations
}

output "frontend_ports" {
  description = "Application Gateway frontend ports."
  value       = module.app_gateway.frontend_ports
}

output "frontend_port_names" {
  description = "Frontend port names."
  value       = module.app_gateway.frontend_port_names
}

output "frontend_port_numbers" {
  description = "Frontend port numbers."
  value       = module.app_gateway.frontend_port_numbers
}

output "backend_address_pools" {
  description = "Application Gateway backend address pools."
  value       = module.app_gateway.backend_address_pools
}

output "backend_address_pool_names" {
  description = "Backend address pool names."
  value       = module.app_gateway.backend_address_pool_names
}

output "backend_address_pool_ip_addresses" {
  description = "Backend address pool IP addresses."
  value       = module.app_gateway.backend_address_pool_ip_addresses
}

output "backend_address_pool_fqdns" {
  description = "Backend address pool FQDNs."
  value       = module.app_gateway.backend_address_pool_fqdns
}

output "backend_http_settings" {
  description = "Application Gateway backend HTTP settings."
  value       = module.app_gateway.backend_http_settings
}

output "backend_http_setting_names" {
  description = "Backend HTTP setting names."
  value       = module.app_gateway.backend_http_setting_names
}

output "backend_http_setting_ports" {
  description = "Backend HTTP setting ports."
  value       = module.app_gateway.backend_http_setting_ports
}

output "backend_http_setting_protocols" {
  description = "Backend HTTP setting protocols."
  value       = module.app_gateway.backend_http_setting_protocols
}

output "backend_http_setting_cookie_based_affinity" {
  description = "Backend HTTP setting cookie based affinity values."
  value       = module.app_gateway.backend_http_setting_cookie_based_affinity
}

output "backend_http_setting_request_timeouts" {
  description = "Backend HTTP setting request timeout values."
  value       = module.app_gateway.backend_http_setting_request_timeouts
}

output "backend_http_setting_probe_names" {
  description = "Backend HTTP setting probe names."
  value       = module.app_gateway.backend_http_setting_probe_names
}

output "http_listeners" {
  description = "Application Gateway HTTP listeners."
  value       = module.app_gateway.http_listeners
}

output "http_listener_names" {
  description = "HTTP listener names."
  value       = module.app_gateway.http_listener_names
}

output "http_listener_protocols" {
  description = "HTTP listener protocols."
  value       = module.app_gateway.http_listener_protocols
}

output "http_listener_host_names" {
  description = "HTTP listener host_name values."
  value       = module.app_gateway.http_listener_host_names
}

output "http_listener_host_names_list" {
  description = "HTTP listener host_names list values."
  value       = module.app_gateway.http_listener_host_names_list
}

output "http_listener_frontend_port_names" {
  description = "HTTP listener frontend port names."
  value       = module.app_gateway.http_listener_frontend_port_names
}

output "http_listener_frontend_ip_configuration_names" {
  description = "HTTP listener frontend IP configuration names."
  value       = module.app_gateway.http_listener_frontend_ip_configuration_names
}

output "request_routing_rules" {
  description = "Application Gateway request routing rules."
  value       = module.app_gateway.request_routing_rules
}

output "request_routing_rule_names" {
  description = "Request routing rule names."
  value       = module.app_gateway.request_routing_rule_names
}

output "request_routing_rule_priorities" {
  description = "Request routing rule priorities."
  value       = module.app_gateway.request_routing_rule_priorities
}

output "request_routing_rule_types" {
  description = "Request routing rule types."
  value       = module.app_gateway.request_routing_rule_types
}

output "request_routing_rule_listener_names" {
  description = "Listener names used by request routing rules."
  value       = module.app_gateway.request_routing_rule_listener_names
}

output "request_routing_rule_backend_pool_names" {
  description = "Backend pool names used by request routing rules."
  value       = module.app_gateway.request_routing_rule_backend_pool_names
}

output "request_routing_rule_backend_http_setting_names" {
  description = "Backend HTTP setting names used by request routing rules."
  value       = module.app_gateway.request_routing_rule_backend_http_setting_names
}

output "probes" {
  description = "Application Gateway probes."
  value       = module.app_gateway.probes
}

output "probe_names" {
  description = "Probe names."
  value       = module.app_gateway.probe_names
}

output "probe_protocols" {
  description = "Probe protocols."
  value       = module.app_gateway.probe_protocols
}

output "probe_paths" {
  description = "Probe paths."
  value       = module.app_gateway.probe_paths
}

output "probe_hosts" {
  description = "Probe hosts."
  value       = module.app_gateway.probe_hosts
}

output "probe_intervals" {
  description = "Probe intervals."
  value       = module.app_gateway.probe_intervals
}

output "probe_timeouts" {
  description = "Probe timeouts."
  value       = module.app_gateway.probe_timeouts
}

output "probe_unhealthy_thresholds" {
  description = "Probe unhealthy thresholds."
  value       = module.app_gateway.probe_unhealthy_thresholds
}

output "ssl_certificates" {
  description = "Application Gateway SSL certificates."
  value       = module.app_gateway.ssl_certificates
  sensitive   = true
}

output "ssl_certificate_names" {
  description = "SSL certificate names."
  value       = module.app_gateway.ssl_certificate_names
}

output "trusted_root_certificates" {
  description = "Application Gateway trusted root certificates."
  value       = module.app_gateway.trusted_root_certificates
  sensitive   = true
}

output "trusted_root_certificate_names" {
  description = "Trusted root certificate names."
  value       = module.app_gateway.trusted_root_certificate_names
}

output "redirect_configurations" {
  description = "Application Gateway redirect configurations."
  value       = module.app_gateway.redirect_configurations
}

output "redirect_configuration_names" {
  description = "Redirect configuration names."
  value       = module.app_gateway.redirect_configuration_names
}

output "app_gateway_identity" {
  description = "Application Gateway identity."
  value       = module.app_gateway.identity
}

output "app_gateway_waf_configuration" {
  description = "Application Gateway WAF configuration."
  value       = module.app_gateway.waf_configuration
}

output "app_gateway_public_ip" {
  description = "Application Gateway clean public IP object."
  value       = module.app_gateway.public_ip
}

output "app_gateway_public_ip_id" {
  description = "Application Gateway public IP ID."
  value       = module.app_gateway.public_ip_id
}

output "app_gateway_public_ip_name" {
  description = "Application Gateway public IP name."
  value       = module.app_gateway.public_ip_name
}

output "app_gateway_public_ip_address" {
  description = "Application Gateway public IP address."
  value       = module.app_gateway.public_ip_address
}

output "app_gateway_public_ip_fqdn" {
  description = "Application Gateway public IP FQDN. This is useful for Traffic Manager external endpoint target."
  value       = module.app_gateway.public_ip_fqdn
}

output "app_gateway_public_ip_domain_name_label" {
  description = "Application Gateway public IP domain name label."
  value       = module.app_gateway.public_ip_domain_name_label
}

output "app_gateway_public_ip_allocation_method" {
  description = "Application Gateway public IP allocation method."
  value       = module.app_gateway.public_ip_allocation_method
}

output "app_gateway_public_ip_sku" {
  description = "Application Gateway public IP SKU."
  value       = module.app_gateway.public_ip_sku
}

output "app_gateway_public_ip_sku_tier" {
  description = "Application Gateway public IP SKU tier."
  value       = module.app_gateway.public_ip_sku_tier
}

output "app_gateway_public_ip_zones" {
  description = "Application Gateway public IP zones."
  value       = module.app_gateway.public_ip_zones
}
*/
output "app_gateway_backend_private_ip_addresses" {
  description = "Backend private IP addresses passed to Application Gateway."
  value       = module.app_gateway.backend_private_ip_addresses
}

