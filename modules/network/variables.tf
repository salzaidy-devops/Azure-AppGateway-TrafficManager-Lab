variable "context" {
  type = map(string)
}

variable "resource_group_name" {
  description = "Name of the resource group where the virtual network will be created."
  type        = string
}

variable "location" {
  description = "Azure region where the virtual network will be created."
  type        = string
}


# variable "vnet_pattern" {
#   type = object({
#     vnet_name     = string
#     address_space = list(string)

#     subnets = map(object({
#       name             = string
#       address_prefixes = list(string)
#     }))
#   })
# }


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