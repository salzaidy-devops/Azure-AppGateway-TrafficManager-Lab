locals {

  # return the whole subnet object, not only the NSG rule.
  subnets_with_nsg_rules = {
    # Loop through all subnets and check if they have NSG rules defined. If they do, include them in the subnets_with_nsg_rules map.
    # subnet_name = "vm"
    # subnet_value = the full vm subnet object
    for subnet_name, subnet_value in var.vnet_pattern.subnets :
    subnet_name => subnet_value
    if length(subnet_value.nsg_rules) > 0
  }

  # It returns each rule using a unique key made from the subnet key and rule key, 
  # and the value contains the full rule configuration plus the subnet name 
  # so Terraform knows which network security group (NSG) to attach it to.
  flattened_nsg_rules = length(local.subnets_with_nsg_rules) == 0 ? {} : merge([

    for subnet_name, subnet_value in local.subnets_with_nsg_rules : {
      # Loop through all NSG rules for each subnet and create a new map entry for each rule with a unique key 
      # in the format <subnet_key>-<rule_name>.
      # rule_name = "vm-allow_http_from_appgw"
      # value = the whole rule object + subnet_key added inside it
      for rule_name, rule_value in subnet_value.nsg_rules :
      # "vm-allow_http_from_appgw"
      "${subnet_name}-${rule_name}" => merge(rule_value, {
        subnet_name = subnet_name
      })
    }
  ]...)
}

resource "azurerm_virtual_network" "vm_vnet" {
  name                = var.vnet_pattern.name
  location            = var.location
  resource_group_name = var.resource_group_name

  address_space           = var.vnet_pattern.address_space
  dns_servers             = var.vnet_pattern.dns_servers
  bgp_community           = var.vnet_pattern.bgp_community
  edge_zone               = var.vnet_pattern.edge_zone
  flow_timeout_in_minutes = var.vnet_pattern.flow_timeout_in_minutes

  tags = var.context
}

resource "azurerm_subnet" "subnets" {
  for_each = var.vnet_pattern.subnets

  name                 = each.value.name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vm_vnet.name
  address_prefixes     = each.value.address_prefixes

  private_endpoint_network_policies             = each.value.private_endpoint_network_policies
  private_link_service_network_policies_enabled = each.value.private_link_service_network_policies_enabled
  service_endpoints                             = each.value.service_endpoints
  service_endpoint_policy_ids                   = each.value.service_endpoint_policy_ids
  default_outbound_access_enabled               = each.value.default_outbound_access_enabled

  dynamic "delegation" {
    for_each = each.value.delegation == null ? [] : [each.value.delegation]

    content {
      name = delegation.value.name

      service_delegation {
        name    = delegation.value.service_delegation.name
        actions = delegation.value.service_delegation.actions
      }
    }
  }
}

resource "azurerm_network_security_group" "this" {
  for_each = local.subnets_with_nsg_rules

  name                = "${each.value.name}-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.context
}

resource "azurerm_network_security_rule" "this" {
#    each.key = "vm-allow_http_from_appgw" 

#   each.value = {
#     name                       = "Allow-HTTP-From-AppGatewaySubnet"
#     priority                   = 100
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "80"
#     source_address_prefix      = "10.1.1.0/24"
#     destination_address_prefix = "*"
#     subnet_key                 = "vm"
#   }


  for_each = local.flattened_nsg_rules

  name                        = each.value.name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.this[each.value.subnet_name].name
}

resource "azurerm_subnet_network_security_group_association" "this" {
  for_each = local.subnets_with_nsg_rules

  subnet_id                 = azurerm_subnet.subnets[each.key].id
  network_security_group_id = azurerm_network_security_group.this[each.key].id
}

resource "azurerm_public_ip" "bastion" {
  
  name                = "${var.vnet_pattern.name}-bastion-pip"
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_bastion_host" "this" {

  name                = "${var.vnet_pattern.name}-bastion"
  resource_group_name = var.resource_group_name
  location            = var.location

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.subnets["bastion"].id
    public_ip_address_id = azurerm_public_ip.bastion.id
  }
}