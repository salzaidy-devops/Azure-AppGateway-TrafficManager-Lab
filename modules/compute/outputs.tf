output "virtual_machines" {
  description = "Full Windows virtual machine objects, keyed by VM key."
  value       = azurerm_windows_virtual_machine.this
  sensitive   = true
}

output "virtual_machine_ids" {
  description = "Windows virtual machine IDs, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.id
  }
}

output "virtual_machine_names" {
  description = "Windows virtual machine Azure resource names, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.name
  }
}

output "virtual_machine_computer_names" {
  description = "Windows computer names, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.computer_name
  }
}

output "virtual_machine_locations" {
  description = "Windows virtual machine locations, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.location
  }
}

output "virtual_machine_resource_group_names" {
  description = "Windows virtual machine resource group names, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.resource_group_name
  }
}

output "virtual_machine_sizes" {
  description = "Windows virtual machine sizes, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.size
  }
}

output "virtual_machine_zones" {
  description = "Availability zones used by the Windows virtual machines, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.zone
  }
}

output "virtual_machine_admin_usernames" {
  description = "Admin usernames for the Windows virtual machines, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.admin_username
  }
  sensitive = true
}

output "virtual_machine_private_ip_addresses" {
  description = "Primary private IP addresses from the VM network interfaces, keyed by VM key."
  value = {
    for vm_key, nic in azurerm_network_interface.this :
    vm_key => nic.private_ip_address
  }
}

output "virtual_machine_private_ip_addresses_list" {
  description = "List of VM private IP addresses. Useful for Application Gateway backend pools."
  value = [
    for vm_key, nic in azurerm_network_interface.this :
    nic.private_ip_address
  ]
}

output "virtual_machine_identity" {
  description = "Managed identity information for the Windows virtual machines, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.identity
  }
}

output "virtual_machine_os_disks" {
  description = "Operating system disk blocks from the Windows virtual machines, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.os_disk
  }
}

output "virtual_machine_source_image_references" {
  description = "Source image references used by the Windows virtual machines, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.source_image_reference
  }
}

output "virtual_machine_network_interface_ids" {
  description = "Network interface IDs attached to each Windows virtual machine, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.network_interface_ids
  }
}

output "virtual_machine_tags" {
  description = "Tags applied to the Windows virtual machines, keyed by VM key."
  value = {
    for vm_key, vm in azurerm_windows_virtual_machine.this :
    vm_key => vm.tags
  }
}

output "network_interfaces" {
  description = "Full network interface objects, keyed by VM key."
  value       = azurerm_network_interface.this
}

output "network_interface_ids" {
  description = "Network interface IDs, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.id
  }
}

output "network_interface_names" {
  description = "Network interface names, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.name
  }
}

output "network_interface_private_ip_addresses" {
  description = "Network interface private IP addresses, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.private_ip_address
  }
}

output "network_interface_private_ip_addresses_list" {
  description = "List of network interface private IP addresses."
  value = [
    for nic_key, nic in azurerm_network_interface.this :
    nic.private_ip_address
  ]
}

output "network_interface_mac_addresses" {
  description = "Network interface MAC addresses, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.mac_address
  }
}

output "network_interface_virtual_machine_ids" {
  description = "Virtual machine IDs associated with each network interface, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.virtual_machine_id
  }
}

output "network_interface_ip_configurations" {
  description = "Full IP configuration blocks for network interfaces, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.ip_configuration
  }
}

output "network_interface_applied_dns_servers" {
  description = "Applied DNS servers on each network interface, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.applied_dns_servers
  }
}

output "network_interface_internal_domain_name_suffix" {
  description = "Internal domain name suffix for each network interface, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.internal_domain_name_suffix
  }
}

output "network_interface_tags" {
  description = "Tags applied to network interfaces, keyed by VM key."
  value = {
    for nic_key, nic in azurerm_network_interface.this :
    nic_key => nic.tags
  }
}

output "public_ips" {
  description = "Full public IP objects, keyed by VM key. Empty if public IPs are disabled."
  value       = azurerm_public_ip.this
}

output "public_ip_ids" {
  description = "Public IP IDs, keyed by VM key. Empty if public IPs are disabled."
  value = {
    for pip_key, pip in azurerm_public_ip.this :
    pip_key => pip.id
  }
}

output "public_ip_names" {
  description = "Public IP names, keyed by VM key. Empty if public IPs are disabled."
  value = {
    for pip_key, pip in azurerm_public_ip.this :
    pip_key => pip.name
  }
}

output "public_ip_addresses" {
  description = "Public IP addresses, keyed by VM key. Empty if public IPs are disabled."
  value = {
    for pip_key, pip in azurerm_public_ip.this :
    pip_key => pip.ip_address
  }
}

output "public_ip_fqdns" {
  description = "Public IP fully qualified domain names, keyed by VM key. Empty if public IPs are disabled or no domain label is configured."
  value = {
    for pip_key, pip in azurerm_public_ip.this :
    pip_key => pip.fqdn
  }
}

output "public_ip_domain_name_labels" {
  description = "Public IP domain name labels, keyed by VM key. Empty if public IPs are disabled."
  value = {
    for pip_key, pip in azurerm_public_ip.this :
    pip_key => pip.domain_name_label
  }
}

output "public_ip_tags" {
  description = "Tags applied to public IPs, keyed by VM key."
  value = {
    for pip_key, pip in azurerm_public_ip.this :
    pip_key => pip.tags
  }
}

output "data_disks" {
  description = "Full managed data disk objects, keyed by VM-disk key."
  value       = azurerm_managed_disk.data_disk
}

output "data_disk_ids" {
  description = "Managed data disk IDs, keyed by VM-disk key."
  value = {
    for disk_key, disk in azurerm_managed_disk.data_disk :
    disk_key => disk.id
  }
}

output "data_disk_names" {
  description = "Managed data disk names, keyed by VM-disk key."
  value = {
    for disk_key, disk in azurerm_managed_disk.data_disk :
    disk_key => disk.name
  }
}

output "data_disk_sizes_gb" {
  description = "Managed data disk sizes in GB, keyed by VM-disk key."
  value = {
    for disk_key, disk in azurerm_managed_disk.data_disk :
    disk_key => disk.disk_size_gb
  }
}

output "data_disk_storage_account_types" {
  description = "Managed data disk storage account types, keyed by VM-disk key."
  value = {
    for disk_key, disk in azurerm_managed_disk.data_disk :
    disk_key => disk.storage_account_type
  }
}

output "data_disk_zones" {
  description = "Managed data disk zones, keyed by VM-disk key."
  value = {
    for disk_key, disk in azurerm_managed_disk.data_disk :
    disk_key => disk.zone
  }
}

output "data_disk_tags" {
  description = "Tags applied to managed data disks, keyed by VM-disk key."
  value = {
    for disk_key, disk in azurerm_managed_disk.data_disk :
    disk_key => disk.tags
  }
}

output "data_disk_attachments" {
  description = "Full data disk attachment objects, keyed by VM-disk key."
  value       = azurerm_virtual_machine_data_disk_attachment.this
}

output "data_disk_attachment_ids" {
  description = "Data disk attachment IDs, keyed by VM-disk key."
  value = {
    for attachment_key, attachment in azurerm_virtual_machine_data_disk_attachment.this :
    attachment_key => attachment.id
  }
}

output "data_disk_attachment_luns" {
  description = "Data disk attachment logical unit numbers, keyed by VM-disk key."
  value = {
    for attachment_key, attachment in azurerm_virtual_machine_data_disk_attachment.this :
    attachment_key => attachment.lun
  }
}

output "data_disk_attachment_caching" {
  description = "Data disk attachment caching settings, keyed by VM-disk key."
  value = {
    for attachment_key, attachment in azurerm_virtual_machine_data_disk_attachment.this :
    attachment_key => attachment.caching
  }
}

output "extensions" {
  description = "Full virtual machine extension objects, keyed by VM-extension key."
  value       = azurerm_virtual_machine_extension.this
  sensitive   = true
}

output "extension_ids" {
  description = "Virtual machine extension IDs, keyed by VM-extension key."
  value = {
    for extension_key, extension in azurerm_virtual_machine_extension.this :
    extension_key => extension.id
  }
}

output "extension_names" {
  description = "Virtual machine extension names, keyed by VM-extension key."
  value = {
    for extension_key, extension in azurerm_virtual_machine_extension.this :
    extension_key => extension.name
  }
}

output "extension_types" {
  description = "Virtual machine extension types, keyed by VM-extension key."
  value = {
    for extension_key, extension in azurerm_virtual_machine_extension.this :
    extension_key => extension.type
  }
}

output "extension_publishers" {
  description = "Virtual machine extension publishers, keyed by VM-extension key."
  value = {
    for extension_key, extension in azurerm_virtual_machine_extension.this :
    extension_key => extension.publisher
  }
}

output "extension_type_handler_versions" {
  description = "Virtual machine extension type handler versions, keyed by VM-extension key."
  value = {
    for extension_key, extension in azurerm_virtual_machine_extension.this :
    extension_key => extension.type_handler_version
  }
}

output "shutdown_schedules" {
  description = "Full shutdown schedule objects, keyed by VM key. Empty if shutdown schedule is disabled."
  value       = azurerm_dev_test_global_vm_shutdown_schedule.this
}

output "shutdown_schedule_ids" {
  description = "Shutdown schedule IDs, keyed by VM key. Empty if shutdown schedule is disabled."
  value = {
    for schedule_key, schedule in azurerm_dev_test_global_vm_shutdown_schedule.this :
    schedule_key => schedule.id
  }
}

output "shutdown_schedule_daily_recurrence_times" {
  description = "Shutdown schedule daily recurrence times, keyed by VM key."
  value = {
    for schedule_key, schedule in azurerm_dev_test_global_vm_shutdown_schedule.this :
    schedule_key => schedule.daily_recurrence_time
  }
}

output "shutdown_schedule_timezones" {
  description = "Shutdown schedule time zones, keyed by VM key."
  value = {
    for schedule_key, schedule in azurerm_dev_test_global_vm_shutdown_schedule.this :
    schedule_key => schedule.timezone
  }
}

output "gallery_application_assignments" {
  description = "Full gallery application assignment objects, keyed by VM-application key."
  value       = azurerm_virtual_machine_gallery_application_assignment.this
}

output "gallery_application_assignment_ids" {
  description = "Gallery application assignment IDs, keyed by VM-application key."
  value = {
    for assignment_key, assignment in azurerm_virtual_machine_gallery_application_assignment.this :
    assignment_key => assignment.id
  }
}

output "gallery_application_version_ids" {
  description = "Gallery application version IDs assigned to VMs, keyed by VM-application key."
  value = {
    for assignment_key, assignment in azurerm_virtual_machine_gallery_application_assignment.this :
    assignment_key => assignment.gallery_application_version_id
  }
}

output "compute_summary" {
  description = "Clean summary of compute resources for learning and reuse."
  value = {
    vm_ids                         = { for k, v in azurerm_windows_virtual_machine.this : k => v.id }
    vm_names                       = { for k, v in azurerm_windows_virtual_machine.this : k => v.name }
    vm_computer_names              = { for k, v in azurerm_windows_virtual_machine.this : k => v.computer_name }
    vm_sizes                       = { for k, v in azurerm_windows_virtual_machine.this : k => v.size }
    vm_private_ip_addresses        = { for k, v in azurerm_network_interface.this : k => v.private_ip_address }
    vm_private_ip_addresses_list   = [for k, v in azurerm_network_interface.this : v.private_ip_address]
    network_interface_ids          = { for k, v in azurerm_network_interface.this : k => v.id }
    network_interface_names        = { for k, v in azurerm_network_interface.this : k => v.name }
    public_ip_ids                  = { for k, v in azurerm_public_ip.this : k => v.id }
    public_ip_addresses            = { for k, v in azurerm_public_ip.this : k => v.ip_address }
    public_ip_fqdns                = { for k, v in azurerm_public_ip.this : k => v.fqdn }
    data_disk_ids                  = { for k, v in azurerm_managed_disk.data_disk : k => v.id }
    extension_ids                  = { for k, v in azurerm_virtual_machine_extension.this : k => v.id }
    shutdown_schedule_ids          = { for k, v in azurerm_dev_test_global_vm_shutdown_schedule.this : k => v.id }
    gallery_application_assignment_ids = {
      for k, v in azurerm_virtual_machine_gallery_application_assignment.this :
      k => v.id
    }
  }
}


/*
{
additional_capabilities = list of object
  additional_unattend_content = list of object
  admin_password = string
  admin_username = string
  allow_extension_operations = bool
  automatic_updates_enabled = bool
  availability_set_id = string
  boot_diagnostics = list of object
  bypass_platform_safety_checks_on_user_schedule_enabled = bool
  capacity_reservation_group_id = string
  computer_name = string
  custom_data = string
  dedicated_host_group_id = string
  dedicated_host_id = string
  disk_controller_type = string
  edge_zone = string
  enable_automatic_updates = bool
  encryption_at_host_enabled = bool
  eviction_policy = string
  extensions_time_budget = string
  gallery_application = list of object
  hotpatching_enabled = bool
  id = string
  identity = list of object
  license_type = string
  location = string
  max_bid_price = number
  name = string
  network_interface_ids = list of string
  os_disk = list of object
  os_image_notification = list of object
  os_managed_disk_id = string
  patch_assessment_mode = string
  patch_mode = string
  plan = list of object
  platform_fault_domain = number
  priority = string
  private_ip_address = string
  private_ip_addresses = list of string
  provision_vm_agent = bool
  proximity_placement_group_id = string
  public_ip_address = string
  public_ip_addresses = list of string
  reboot_setting = string
  resource_group_name = string
  secret = list of object
  secure_boot_enabled = bool
  size = string
  source_image_id = string
  source_image_reference = list of object
  tags = map of string
  termination_notification = list of object
  timeouts = {
    create = string
    delete = string
    read = string
    update = string
  }
  timezone = string
  user_data = string
  virtual_machine_id = string
  virtual_machine_scale_set_id = string
  vm_agent_platform_updates_enabled = bool
  vtpm_enabled = bool
  winrm_listener = set of object
  zone = string
}
*/
