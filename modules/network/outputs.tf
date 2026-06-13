output "vnet" {
  description = "Full virtual network object."
  value       = azurerm_virtual_network.vm_vnet
}

output "vnet_id" {
  description = "Virtual network ID."
  value       = azurerm_virtual_network.vm_vnet.id
}

output "vnet_name" {
  description = "Virtual network name."
  value       = azurerm_virtual_network.vm_vnet.name
}

output "vnet_location" {
  description = "Virtual network Azure region."
  value       = azurerm_virtual_network.vm_vnet.location
}

output "vnet_resource_group_name" {
  description = "Resource group name of the virtual network."
  value       = azurerm_virtual_network.vm_vnet.resource_group_name
}

output "vnet_address_space" {
  description = "Address space of the virtual network."
  value       = azurerm_virtual_network.vm_vnet.address_space
}

output "vnet_guid" {
  description = "Virtual network GUID."
  value       = azurerm_virtual_network.vm_vnet.guid
}

output "subnets" {
  description = "Full subnet objects, keyed by subnet key."
  value       = azurerm_subnet.subnets
}

output "subnet_ids" {
  description = "Subnet IDs, keyed by subnet key."
  value = {
    for subnet_key, subnet in azurerm_subnet.subnets :
    subnet_key => subnet.id
  }
}

output "subnet_names" {
  description = "Subnet names, keyed by subnet key."
  value = {
    for subnet_key, subnet in azurerm_subnet.subnets :
    subnet_key => subnet.name
  }
}

output "subnet_address_prefixes" {
  description = "Subnet address prefixes, keyed by subnet key."
  value = {
    for subnet_key, subnet in azurerm_subnet.subnets :
    subnet_key => subnet.address_prefixes
  }
}

output "app_gateway_subnet_id" {
  description = "Application Gateway subnet ID."
  value       = azurerm_subnet.subnets["app_gateway"].id
}

output "vm_subnet_id" {
  description = "VM subnet ID."
  value       = azurerm_subnet.subnets["vm"].id
}

output "bastion_subnet_id" {
  description = "Azure Bastion subnet ID."
  value       = azurerm_subnet.subnets["bastion"].id
}