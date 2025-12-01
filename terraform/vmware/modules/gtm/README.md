<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| local | n/a |
| template | n/a |
| vsphere | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| AS3\_URL | # Please check and update the latest AS3 URL from https://github.com/F5Networks/f5-appsvcs-extension/releases/latest | `string` | `"https://github.com/F5Networks/f5-appsvcs-extension/releases/download/v3.16.0/f5-appsvcs-3.16.0-6.noarch.rpm"` | no |
| DO\_onboard\_URL | # Please check and update the latest DO URL from https://github.com/F5Networks/f5-declarative-onboarding/releases | `string` | `"https://github.com/F5Networks/f5-declarative-onboarding/releases/download/v1.9.0/f5-declarative-onboarding-1.9.0-1.noarch.rpm"` | no |
| adminAccountName | n/a | `string` | `"xadmin"` | no |
| backend01ext | n/a | `string` | `"10.0.20.101"` | no |
| bigip\_admin\_password | bigip admin password | `any` | n/a | yes |
| dns\_server | n/a | `string` | `"8.8.8.8"` | no |
| dns\_server\_list | n/a | `list` | <pre>[<br>  "192.168.2.251",<br>  "8.8.8.8"<br>]</pre> | no |
| domain | n/a | `string` | `"vin-lab.com"` | no |
| f5vm01\_client | n/a | `string` | `"192.168.30.53"` | no |
| f5vm01\_ext | n/a | `string` | `"192.168.1.53"` | no |
| f5vm01\_int | n/a | `string` | `"192.168.2.53"` | no |
| f5vm01\_mgmt | gtm-01 | `string` | `"192.168.20.53"` | no |
| f5vm01\_server | n/a | `string` | `"192.168.3.53"` | no |
| f5vm01\_virtuals | n/a | `string` | `"192.168.10.53"` | no |
| f5vm01int | n/a | `string` | `"10.0.3.111"` | no |
| f5vm02\_client | n/a | `string` | `"192.168.30.249"` | no |
| f5vm02\_ext | n/a | `string` | `"192.168.1.249"` | no |
| f5vm02\_int | n/a | `string` | `"192.168.2.249"` | no |
| f5vm02\_mgmt | n/a | `string` | `"192.168.20.249"` | no |
| f5vm02\_server | n/a | `string` | `"192.168.3.249"` | no |
| f5vm02\_virtuals | n/a | `string` | `"192.168.10.249"` | no |
| f5vm02ext | n/a | `string` | `"10.0.30.4"` | no |
| f5vm02ext\_sec | n/a | `string` | `"10.90.2.12"` | no |
| f5vm02int | n/a | `string` | `"10.0.20.4"` | no |
| f5vm02mgmt | n/a | `string` | `"10.0.10.4"` | no |
| f5vm0ext\_sec | n/a | `string` | `"10.90.2.11"` | no |
| host1\_name | n/a | `string` | `"gtm-vm01"` | no |
| host2\_name | n/a | `string` | `"f5vm02"` | no |
| libs\_dir | n/a | `string` | `"/config/cloud/gcp/node_modules"` | no |
| license1 | n/a | `string` | `""` | no |
| license2 | n/a | `string` | `""` | no |
| ntp\_server | n/a | `string` | `"0.us.pool.ntp.org"` | no |
| onboard\_log | n/a | `string` | `"/var/log/startup-script.log"` | no |
| timezone | n/a | `string` | `"EST"` | no |
| vm\_admin\_password | vm admin pass | `string` | `""` | no |
| vm\_count | The number of virtual machine instances | `string` | `"1"` | no |
| vm\_cpu | Number of vCPU for the vSphere virtual machines | `string` | `"2"` | no |
| vm\_datastore | Datastore used for the vSphere virtual machines | `string` | `"synology2_ssd"` | no |
| vm\_dns | DNS for the vSphere virtual machine | `string` | `"192.168.2.251"` | no |
| vm\_domain | Domain for the vSphere virtual machine | `string` | `"vin-lab.com"` | no |
| vm\_gateway | Gateway for the vSphere virtual machine | `string` | `"192.168.3.254"` | no |
| vm\_ip | Ip used for the vSphere virtual machine | `string` | `""` | no |
| vm\_linked\_clone | Use linked clone to create the vSphere virtual machine from the template (true/false). If you would like to use the linked clone feature, your template need to have one and only one snapshot | `string` | `"false"` | no |
| vm\_mgmt\_gw | vm mgmt gw | `string` | `"192.168.20.254"` | no |
| vm\_mgmt\_ip | vm mgmt ip 192.168.10x will append machine number as last address number | `string` | `"192.168.20.11"` | no |
| vm\_name | The name of the vSphere virtual machines and the hostname of the machine | `string` | `"gtm"` | no |
| vm\_netmask | Netmask used for the vSphere virtual machine (example: 24) | `string` | `"24"` | no |
| vm\_network\_1 | Network used for the vSphere virtual machines | `string` | `"192.168.20.0/24_mgmt_vlan20"` | no |
| vm\_network\_2 | Network used for the vSphere virtual machines | `string` | `"192.168.1.0"` | no |
| vm\_network\_3 | Network used for the vSphere virtual machines | `string` | `"any"` | no |
| vm\_network\_4 | Network used for the vSphere virtual machines | `string` | `"192.168.2.0"` | no |
| vm\_ram | Amount of RAM for the vSphere virtual machines (example: 2048) | `string` | `"4096"` | no |
| vm\_root\_password | vm root pass | `string` | `""` | no |
| vm\_tags\_application | application name tag | `any` | n/a | yes |
| vm\_tags\_environment | environment name | `any` | n/a | yes |
| vm\_template | Template used to create the vSphere virtual machines | `string` | `"BIGIP-15.1.2-0.0.9.ALL"` | no |
| vsphere\_cluster | vSphere cluster | `string` | `"BladeCenter"` | no |
| vsphere\_datacenter | vSphere datacenter | `any` | n/a | yes |
| vsphere\_folder\_env | vsphere environment folder | `string` | `"dev"` | no |

## Outputs

| Name | Description |
|------|-------------|
| instances | n/a |

<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
