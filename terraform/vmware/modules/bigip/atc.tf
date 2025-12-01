## onboarding
// data "template_file" "vm01_do_json" {
//   template = file("${path.root}/templates/bigip/do-ha.json.tpl")
//   vars = {
//     local_host            = "${var.vm_name}-01-${var.vsphere_folder_env}.${var.vm_domain}"
//     license               = var.license1
//     dnsServer             = var.dns_server_list
//     dnsSuffix             = var.vm_domain
//     ntpServer             = var.vm_ntp_servers
//     timezone              = var.vm_time_zone
//     vlanExternalInterface = "1.1"
//     vlanExternalTagging   = var.vm_external_tagging
//     vlanExternalTag       = var.vm_external_tag
//     vlanExternalIp        = "${var.vm_external_ip1}/${var.vm_external_netmask}"
//     vlanInternalInterface = "1.2"
//     vlanInternalTagging   = var.vm_internal_tagging
//     vlanInternalTag       = var.vm_internal_tag
//     vlanInternalIp        = "${var.vm_internal_ip1}/${var.vm_internal_netmask}"
//     vlanHaInterface       = "1.3"
//     vlanHaTagging         = var.vm_ha_tagging
//     vlanHaTag             = var.vm_ha_tag
//     vlanHaIp              = "${var.vm_ha_ip1}/${var.vm_ha_netmask}"
//     externalGateway       = var.vm_external_gw
//     internalGateway       = var.vm_internal_gw
//     provisioning          = var.provisioning
//   }
// }
// data "template_file" "vm02_do_json" {
//   template = file("${path.root}/templates/bigip/do-ha.json.tpl")
//   vars = {
//     local_host            = "${var.vm_name}-02-${var.vsphere_folder_env}.${var.vm_domain}"
//     license               = var.license2
//     dnsServer             = var.dns_server_list
//     dnsSuffix             = var.vm_domain
//     ntpServer             = var.vm_ntp_servers
//     timezone              = var.vm_time_zone
//     vlanExternalInterface = "1.1"
//     vlanExternalTagging   = var.vm_external_tagging
//     vlanExternalTag       = var.vm_external_tag
//     vlanExternalIp        = "${var.vm_external_ip2}/${var.vm_external_netmask}"
//     vlanInternalInterface = "1.2"
//     vlanInternalTagging   = var.vm_internal_tagging
//     vlanInternalTag       = var.vm_internal_tag
//     vlanInternalIp        = "${var.vm_internal_ip2}/${var.vm_internal_netmask}"
//     vlanHaInterface       = "1.3"
//     vlanHaTagging         = var.vm_ha_tagging
//     vlanHaTag             = var.vm_ha_tag
//     vlanHaIp              = "${var.vm_ha_ip2}/${var.vm_ha_netmask}"
//     externalGateway       = var.vm_external_gw
//     internalGateway       = var.vm_internal_gw
//     provisioning          = var.provisioning
//   }
// }
data "template_file" "vm01_do_json" {
  template = file("${path.root}/templates/bigip/do-ha.json.tpl")
  vars = {
    local_host            = "${var.vm_name}-01-${var.vsphere_folder_env}.${var.vm_domain}"
    remote_host           = "${var.vm_name}-02-${var.vsphere_folder_env}.${var.vm_domain}"
    remote_host_ip        = var.atc_config["bigip-02"].mgmtIp
    license               = var.license1
    bigip_admin_password  = var.bigip_admin_password
    bigip_admin           = var.atc_config["bigip-01"].adminUserName
    dnsServer             = var.atc_config["bigip-01"].ntpServerList
    dnsSuffix             = var.atc_config["bigip-01"].domain
    ntpServer             = var.atc_config["bigip-01"].ntpServerList
    timezone              = var.atc_config["bigip-01"].timeZone
    vlanExternalInterface = "1.1"
    vlanExternalTagging   = var.atc_config["bigip-01"].vlanExternalTagging
    vlanExternalTag       = var.atc_config["bigip-01"].vlanExternalTag
    vlanExternalIp        = var.atc_config["bigip-01"].vlanExternalIp
    vlanInternalInterface = "1.2"
    vlanInternalTagging   = var.atc_config["bigip-01"].vlanInternalTagging
    vlanInternalTag       = var.atc_config["bigip-01"].vlanInternalTag
    vlanInternalIp        = var.atc_config["bigip-01"].vlanInternalIp
    vlanHaInterface       = "1.3"
    vlanHaTagging         = var.atc_config["bigip-01"].vlanHaTagging
    vlanHaTag             = var.atc_config["bigip-01"].vlanHaTag
    vlanHaIp              = var.atc_config["bigip-01"].vlanHaIp
    externalGateway       = var.atc_config["bigip-01"].externalGateway
    internalGateway       = var.atc_config["bigip-01"].internalGateway
    provisioning          = var.atc_config["bigip-01"].provisioning
  }
}
data "template_file" "vm02_do_json" {
  template = file("${path.root}/templates/bigip/do-ha.json.tpl")
  vars = {
    local_host            = "${var.vm_name}-02-${var.vsphere_folder_env}.${var.vm_domain}"
    remote_host           = "${var.vm_name}-01-${var.vsphere_folder_env}.${var.vm_domain}"
    license               = var.license1
    remote_host_ip        = var.atc_config["bigip-01"].mgmtIp
    bigip_admin           = var.atc_config["bigip-02"].adminUserName
    bigip_admin_password  = var.bigip_admin_password
    dnsServer             = var.atc_config["bigip-02"].ntpServerList
    dnsSuffix             = var.atc_config["bigip-02"].domain
    ntpServer             = var.atc_config["bigip-02"].ntpServerList
    timezone              = var.atc_config["bigip-02"].timeZone
    vlanExternalInterface = "1.1"
    vlanExternalTagging   = var.atc_config["bigip-02"].vlanExternalTagging
    vlanExternalTag       = var.atc_config["bigip-02"].vlanExternalTag
    vlanExternalIp        = var.atc_config["bigip-02"].vlanExternalIp
    vlanInternalInterface = "1.2"
    vlanInternalTagging   = var.atc_config["bigip-02"].vlanInternalTagging
    vlanInternalTag       = var.atc_config["bigip-02"].vlanInternalTag
    vlanInternalIp        = var.atc_config["bigip-02"].vlanInternalIp
    vlanHaInterface       = "1.3"
    vlanHaTagging         = var.atc_config["bigip-02"].vlanHaTagging
    vlanHaTag             = var.atc_config["bigip-02"].vlanHaTag
    vlanHaIp              = var.atc_config["bigip-02"].vlanHaIp
    externalGateway       = var.atc_config["bigip-02"].externalGateway
    internalGateway       = var.atc_config["bigip-02"].internalGateway
    provisioning          = var.atc_config["bigip-02"].provisioning
  }
}
//
data "template_file" "vm_onboard_01" {
  template = file("${path.root}/templates/bigip/runtime-init.sh.tpl")
  vars = {
    onboard_log = var.atc_config["bigip-01"].onboard_log
    DO_Document = data.template_file.vm01_do_json.rendered
    initVersion = var.atc_config["bigip-01"].initVersion
    doVersion   = var.atc_config["bigip-01"].doVersion
    as3Version  = var.atc_config["bigip-01"].as3Version
    tsVersion   = var.atc_config["bigip-01"].tsVersion
    cfVersion   = var.atc_config["bigip-01"].cfVersion
    fastVersion = var.atc_config["bigip-01"].fastVersion
  }
}
data "template_file" "vm_onboard_02" {
  template = file("${path.root}/templates/bigip/runtime-init.sh.tpl")
  vars = {
    onboard_log = var.atc_config["bigip-02"].onboard_log
    DO_Document = data.template_file.vm02_do_json.rendered
    initVersion = var.atc_config["bigip-02"].initVersion
    doVersion   = var.atc_config["bigip-02"].doVersion
    as3Version  = var.atc_config["bigip-02"].as3Version
    tsVersion   = var.atc_config["bigip-02"].tsVersion
    cfVersion   = var.atc_config["bigip-02"].cfVersion
    fastVersion = var.atc_config["bigip-02"].fastVersion
  }
}
# onboard debug
resource "local_file" "onboard_file_01" {
  content  = data.template_file.vm_onboard_01.rendered
  filename = "${path.module}/onboard_${var.vm_name}_01.sh"
}
resource "local_file" "onboard_file_02" {
  content  = data.template_file.vm_onboard_02.rendered
  filename = "${path.module}/onboard_${var.vm_name}_02.sh"
}
resource "local_file" "do_file_01" {
  content  = data.template_file.vm01_do_json.rendered
  filename = "${path.module}/do_${var.vm_name}_01.json"
}
resource "local_file" "do_file_02" {
  content  = data.template_file.vm02_do_json.rendered
  filename = "${path.module}/do_${var.vm_name}_02.json"
}
