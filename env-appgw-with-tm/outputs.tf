# output "resource_group_name" {
#   value = azurerm_resource_group.vm_rg.name
# }

# output "location" {
#   value = azurerm_resource_group.vm_rg.location
# }


output "network" {
  value = module.network.vnet_details
}

# output "compute_virtual_machines" {
#   value = module.compute.virtual_machines
# }

output "vm_private_ip_addresses" {
  value = {
    for key, vm in module.compute.virtual_machines :
    key => vm.private_ip_address
  }
}

# output "vm_ids" {
#   value = {
#     for key, vm in module.compute.virtual_machines :
#     key => vm.vm_id
#   }
# }

# output "vm_nic_ids" {
#   value = {
#     for key, vm in module.compute.virtual_machines :
#     key => vm.nic_id
#   }
# }


output "app_gateway" {
  value = module.app_gateway.app_gateway_details
}

# output "app_gateway_public_ip_address" {
#   value = module.app_gateway.app_gateway_details.public_ip_address
# }

output "app_gateway_public_ip_address" {
  value = module.app_gateway.app_gateway_public_ip_address
}

output "app_gateway_public_ip_fqdn" {
  value = module.app_gateway.app_gateway_public_ip_fqdn
}


output "traffic_manager" {
  value = module.traffic_manager.traffic_manager_details
}


output "traffic_manager_config" {
  value = module.traffic_manager.traffic_manager_config
}


output "traffic_manager_endpoints" {
  value = module.traffic_manager.traffic_manager_endpoints
}