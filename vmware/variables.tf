#====================#
# vCenter connection #
#====================#

variable "vsphere_user" {
  description = "vSphere user name"
  default     = "svc-terraform@vinlab.com"
}

variable "vsphere_password" {
  description = "vSphere password"
}

variable "vsphere_vcenter" {
  description = "vCenter server FQDN or IP"
  default     = "192.168.3.10"
}

variable "vsphere_unverified_ssl" {
  description = "Is the vCenter using a self signed certificate (true/false)"
  default     = "true"
}

variable "vsphere_datacenter" {
  description = "vSphere datacenter"
  default     = "vin-lab.com"
}

variable "vsphere_cluster" {
  description = "vSphere cluster"
  default     = "BladeCenter"
}

variable "vsphere_folder_development" {
  description = "vSphere folder development"
  default     = "development"
}

variable "vsphere_folder_staging" {
  description = "vSphere folder staging"
  default     = "staging"
}

variable "vsphere_folder_production" {
  description = "vSphere folder production"
  default     = "production"
}
variable "vm_datastore1" {
  description = "Datastore used for the vSphere virtual machines"

}
variable "vm_datastore2" {
  description = "Datastore used for the vSphere virtual machines"
}
# instance options
variable "vm_template_bigip_name" {
  description = "template name to use for bigip instances"
}
variable "vm_linked_clones" {
  description = <<EOF
  "use linked clones for development, set to false for non development deployments.
  Note: disk size must match the source template exactly in this mode"
  EOF
  default     = false
}
variable "vm_bigip_cpu" {
  description = "Number of vCPU for the vSphere virtual machines"
  default     = 4
}

variable "vm_bigip_memory" {
  description = "Amount of RAM for the vSphere virtual machines (example: 4096)"
  default     = 6144
}
variable "vm_bigip_disk_size" {
  description = "Amount of disk in GB for the vSphere virtual machines (example: 76)"
  default     = 76
}
variable "vm_bigip_folder_name" {
  description = "The name of the vSphere virtual machines folder where the instance lives"
  default     = "cis"
}
#====================#
# BIG-IP creds       #
#====================#
resource "random_password" "password" {
  length           = 16
  special          = true
  override_special = "_%@"
}

variable "bigip_admin_password" {
  description = "bigip web gui password"
  default     = ""
}

variable "bigip_root_password" {
  description = "bigip ssh password"
  default     = ""
}
#====================#
# BIG-IP config      #
#====================#
variable "dnsServerListEast" {
  default = ["192.168.2.251", "8.8.8.8"]

}
variable "dnsServerListWest" {
  default = ["192.168.2.251", "8.8.8.8"]

}
variable "vm_name" {
  default = "cis"
}
# networks
variable "networks" {
  description = "Map of network configuration should match vmware network names"
  type        = map(any)
  default = {
    east = {
      network1 = "192.168.20.0/24_mgmt_vlan20"
      network2 = "192.168.1.0"
      network3 = "any"
      network4 = "192.168.2.0"
    },
    west = {
      network1 = "192.168.20.0/24_mgmt_vlan20"
      network2 = "192.168.1.0"
      network3 = "any"
      network4 = "192.168.2.0"
    }
  }
}
variable "license1" { default = "xxx-xxx1" }
variable "license2" { default = "xxx-xxx2" }
variable "license3" { default = "xxx-xxx3" }
variable "license4" { default = "xxx-xxx4" }
variable "dnsServerList" {
  default = ["192.168.2.251", "8.8.8.8"]
}
# instances atc config
variable "atc_config" {
  description = "instance configuration for atc"
  default = {
    east = {
      bigip-01 = {
        # instance
        name         = "cis-east"
        domain       = "vin-lab.com"
        mgmtIp       = "192.168.20.54"
        mgmt_netmask = "24"
        mgmt_gw      = "192.168.20.254"
        onboard_log  = "/var/log/startup-script.log"
        # atc
        initVersion = "1.1.0"
        doVersion   = "1.15.0"
        as3Version  = "3.22.1"
        tsVersion   = "1.14.0"
        cfVersion   = "1.5.0"
        fastVersion = "1.4.0"
        # none,minimal,nominal,dedicated
        provisioning = <<EOF
        "avr": "none",
        "ltm": "nominal",
        "asm": "none",
        "apm": "none",
        "afm": "none",
        "gtm": "none"
        EOF
        # bigip onboarding
        adminUserName = "admin"
        dnsServer     = <<EOF
        "192.168.2.251",
        "8.8.8.8"
        EOF
        dnsSuffix     = "domain.com"
        ntpServerList = <<EOF
        "0.pool.ntp.org",
        "1.pool.ntp.org",
        "2.pool.ntp.org"
        EOF
        #
        timeZone              = "EDT"
        vlanExternalInterface = "1.1"
        vlanExternalTagging   = "true"
        vlanExternalTag       = "4094"
        vlanExternalIp        = "192.168.1.54/24"
        vlanInternalInterface = "1.2"
        vlanInternalTagging   = "true"
        vlanInternalTag       = "4093"
        vlanInternalIp        = "192.168.2.54/24"
        vlanHaInterface       = "1.3"
        vlanHaTagging         = "true"
        vlanHaTag             = "4092"
        vlanHaIp              = "192.168.3.54/24"
        externalGateway       = "192.168.1.254"
        internalGateway       = "192.168.2.254"
      }
      bigip-02 = {
        # instance
        name         = "cis-east"
        domain       = "vin-lab.com"
        mgmtIp       = "192.168.20.55"
        mgmt_netmask = "24"
        mgmt_gw      = "192.168.20.254"
        onboard_log  = "/var/log/startup-script.log"
        # atc
        initVersion = "1.1.0"
        doVersion   = "1.15.0"
        as3Version  = "3.22.1"
        tsVersion   = "1.14.0"
        cfVersion   = "1.5.0"
        fastVersion = "1.4.0"
        # none,minimal,nominal,dedicated
        provisioning = <<EOF
        "avr": "none",
        "ltm": "nominal",
        "asm": "none",
        "apm": "none",
        "afm": "none",
        "gtm": "none"
        EOF
        # bigip onboarding
        adminUserName         = "admin"
        dnsServer             = <<EOF
        "192.168.2.251",
        "8.8.8.8"
        EOF
        dnsSuffix             = "domain.com"
        ntpServerList         = <<EOF
        "0.pool.ntp.org",
        "1.pool.ntp.org",
        "2.pool.ntp.org"
        EOF
        timeZone              = "EDT"
        vlanExternalInterface = "1.1"
        vlanExternalTagging   = "true"
        vlanExternalTag       = "4094"
        vlanExternalIp        = "192.168.1.55/24"
        vlanInternalInterface = "1.2"
        vlanInternalTagging   = "true"
        vlanInternalTag       = "4093"
        vlanInternalIp        = "192.168.2.55/24"
        vlanHaInterface       = "1.3"
        vlanHaTagging         = "true"
        vlanHaTag             = "4092"
        vlanHaIp              = "192.168.3.55/24"
        externalGateway       = "192.168.1.254"
        internalGateway       = "192.168.2.254"
      }
    }
    west = {
      bigip-01 = {
        # instance
        name         = "cis-west"
        domain       = "vin-lab.com"
        mgmtIp       = "192.168.20.56"
        mgmt_netmask = "24"
        mgmt_gw      = "192.168.20.254"
        vm_template  = "BIGIP-15.1.2-0.0.9.ALL"
        onboard_log  = "/var/log/startup-script.log"
        # atc
        initVersion = "1.1.0"
        doVersion   = "1.15.0"
        as3Version  = "3.22.1"
        tsVersion   = "1.14.0"
        cfVersion   = "1.5.0"
        fastVersion = "1.4.0"
        # none,minimal,nominal,dedicated
        provisioning = <<EOF
        "avr": "none",
        "ltm": "nominal",
        "asm": "none",
        "apm": "none",
        "afm": "none",
        "gtm": "none"
        EOF
        # bigip onboarding
        adminUserName         = "admin"
        dnsServer             = <<EOF
        "192.168.2.251",
        "8.8.8.8"
        EOF
        dnsSuffix             = "domain.com"
        ntpServerList         = <<EOF
        "0.pool.ntp.org",
        "1.pool.ntp.org",
        "2.pool.ntp.org"
        EOF
        timeZone              = "EDT"
        vlanExternalInterface = "1.1"
        vlanExternalTagging   = "true"
        vlanExternalTag       = "4094"
        vlanExternalIp        = "192.168.1.56/24"
        vlanInternalInterface = "1.2"
        vlanInternalTagging   = "true"
        vlanInternalTag       = "4093"
        vlanInternalIp        = "192.168.2.56/24"
        vlanHaInterface       = "1.3"
        vlanHaTagging         = "true"
        vlanHaTag             = "4092"
        vlanHaIp              = "192.168.3.56/24"
        externalGateway       = "192.168.1.254"
        internalGateway       = "192.168.2.254"
      }
      bigip-02 = {
        # instance
        name         = "cis-west"
        domain       = "vin-lab.com"
        mgmtIp       = "192.168.20.57"
        mgmt_netmask = "24"
        mgmt_gw      = "192.168.20.254"
        datastore    = "synology_ssd"
        vm_cpu       = "4"
        vm_ram       = "6144"
        disk         = 80
        vm_template  = "BIGIP-15.1.2-0.0.9.ALL"
        onboard_log  = "/var/log/startup-script.log"
        # atc
        initVersion = "1.1.0"
        doVersion   = "1.15.0"
        as3Version  = "3.22.1"
        tsVersion   = "1.14.0"
        cfVersion   = "1.5.0"
        fastVersion = "1.4.0"
        # none,minimal,nominal,dedicated
        provisioning = <<EOF
        "avr": "none",
        "ltm": "nominal",
        "asm": "none",
        "apm": "none",
        "afm": "none",
        "gtm": "none"
        EOF
        # bigip onboarding
        adminUserName         = "admin"
        dnsServer             = <<EOF
        "192.168.2.251",
        "8.8.8.8"
        EOF
        dnsSuffix             = "domain.com"
        ntpServerList         = <<EOF
        "0.pool.ntp.org",
        "1.pool.ntp.org",
        "2.pool.ntp.org"
        EOF
        timeZone              = "EDT"
        vlanExternalInterface = "1.1"
        vlanExternalTagging   = "true"
        vlanExternalTag       = "4094"
        vlanExternalIp        = "192.168.1.57/24"
        vlanInternalInterface = "1.2"
        vlanInternalTagging   = "true"
        vlanInternalTag       = "4093"
        vlanInternalIp        = "192.168.2.57/24"
        vlanHaInterface       = "1.3"
        vlanHaTagging         = "true"
        vlanHaTag             = "4092"
        vlanHaIp              = "192.168.3.57/24"
        externalGateway       = "192.168.1.254"
        internalGateway       = "192.168.2.254"
      }
    }
  }
}
