variable "context" {
  type = map(string)
}

variable "resource_group_name" {
  type = string
}


# variable "app_gateway_public_ip_id" {
#   type = string
# }

variable "app_gateway_endpoints" {
  type = map(object({
    name               = string
    target_resource_id = string
    priority           = optional(number)
    weight             = optional(number)
  }))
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
