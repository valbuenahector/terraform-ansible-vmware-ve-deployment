#====================#
# vCenter connection #
#====================#

variable "vsphere_datacenter" {
  description = "vSphere datacenter"
}

variable "vsphere_cluster" {
  description = "vSphere cluster"
}

variable "vsphere_folder_env" {
  description = "vsphere environment folder"
}
#=========================#
# vSphere virtual machine #
#=========================#
variable "vm_tags_application" {
  description = "application name tag"
}

variable "vm_tags_environment" {
  description = "environment name"
}
variable "vm_datastore1" {
  description = "Datastore used for the vSphere virtual machines"
}
variable "vm_datastore2" {
  description = "Datastore used for the vSphere virtual machines"
}
variable "vm_networks" {
  description = "map of network names"
}

variable "vm_template" {
  description = "Template used to create the vSphere virtual machines"
}
variable "vm_linked_clone" {
  description = "linked clone true or false"
}


variable "vm_domain" {
  description = "Domain for the vSphere virtual machine"
}

variable "vm_cpu" {
  description = "Number of vCPU for the vSphere virtual machines"
  default     = 2
}

variable "vm_memory" {
  description = "Amount of RAM for the vSphere virtual machines (example: 4096)"
  default     = 4096
}
variable "vm_disk_size" {
  description = "Amount of disk in GB for the vSphere virtual machines (example: 76)"
  default     = 76
}
variable "vm_name" {
  description = "The name of the vSphere virtual machines and the hostname of the machine"
}
variable "vm_folder" {
  description = "The name of the vSphere virtual machines folder where the instance lives"
}

variable "vm_mgmt_ip1" {
  description = "vm mgmt ip"
}
variable "vm_mgmt_ip2" {
  description = "vm mgmt ip"
}
variable "vm_mgmt_netmask" {
  description = "Netmask used for the vSphere virtual machine (example: 24)"
}
variable "vm_mgmt_gw" {
  description = "vm mgmt gw"
}
variable "dns_server_list" {
  description = " list of dns servers"
}
# bigip
variable "bigip_admin_password" {
  description = "vm admin pass"
}

variable "bigip_root_password" {
  description = "vm root pass"
}
# instance config
variable "atc_config" {
  description = "instance configuration"
  default = {
  }
}

variable "license1" {
  description = "bigip license key for bring your own license"
}
variable "license2" {
  description = "bigip license key for bring your own license"
}
// variable "vm_ntp_servers" {
//   description = "ntp servers list"
// }

// variable "vm_time_zone" {
//   description = "time zone"
// }
// variable "vm_external_tagging" {
//   description = "external interface tagging true/false"
// }
// variable "vm_external_tag" {
// description = "external interface tag"
// }
// variable "vm_internal_tagging" {
//   description = "internal interface tagging true/false"
// }
// variable "vm_internal_tag" {
// description = "internal interface tag"
// }
// variable "vm_ha_tagging" {
// description = "external interface tagging true/false"
// }
// variable "vm_ha_tag" {
// description = "ha interface tag"
// }
// variable "vm_external_gw" {
// description = "external default gateway"
// }
// variable "vm_internal_gw" {
// description = "internal default gateway"
// }
// variable "provisioning" {
// description = "bigip provisioning"
// }

// variable "vm_external_ip1" {
// description = "external interface ipv4"
// }
// variable "vm_external_ip2" {
// description = "external interface ipv4"
// }
// variable "vm_external_netmask" {
// description = "external interface ipv4 mask"
// }
// variable "vm_internal_ip1" {
// description = "internal interface ipv4"
// }
// variable "vm_internal_ip2" {
// description = "internal interface ipv4"
// }
// variable "vm_internal_netmask" {
// description = "internal interface ipv4"
// }
// variable "vm_ha_ip1" {
// description = "ha interface ipv4"
// }
// variable "vm_ha_ip2" {
// description = "ha interface ipv4"
// }
// variable "vm_ha_netmask" {
// description = "ha interface mask"
// }
