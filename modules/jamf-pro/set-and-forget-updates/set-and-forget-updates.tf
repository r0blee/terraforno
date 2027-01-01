data "jamfplatform_device_groups" "all_managed_clients" {
  filter = [
    {
      selector = "name"
      argument = "All Managed Clients"
    },
    {
      join_with = "and"
      selector  = "groupType"
      argument  = "SMART"
    }
  ]
}

data "jamfplatform_device_groups" "all_managed_ipads" {
  filter = [
    {
      selector = "name"
      argument = "All Managed iPads"
    },
    {
      join_with = "and"
      selector  = "groupType"
      argument  = "SMART"
    }
  ]
}

data "jamfplatform_device_groups" "all_managed_iphones" {
  filter = [
    {
      selector = "name"
      argument = "All Managed iPhones"
    },
    {
      join_with = "and"
      selector  = "groupType"
      argument  = "SMART"
    }
  ]
}



resource "jamfplatform_blueprints_blueprint" "set_and_forget_os_updates" {
  name = "Set and Forget OS Updates"
  component_blocks = [
    {
      software_update = {
        deployment_time       = "17:00"
        details_url_value     = "https://support.apple.com/en-us/100100"
        enforce_after_days    = 7
        ignore_major_versions = false
      }
    }
  ]
  deployed = false
  device_groups = concat(
    data.jamfplatform_device_groups.all_managed_clients.device_groups[*].id,
    data.jamfplatform_device_groups.all_managed_iphones.device_groups[*].id,
    data.jamfplatform_device_groups.all_managed_ipads.device_groups[*].id,
  )
}

output "debug_all_managed_clients" {
  value = data.jamfplatform_device_groups.all_managed_clients
}