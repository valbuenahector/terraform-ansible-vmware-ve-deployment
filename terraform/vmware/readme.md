# setup

```bash
cp admin.auto.tfvars.example admin.auto.tfvars
# !!MODIFY TO YOUR SETTINGS!!!
#
# MODIFY the variables.tf or answer them with admin.auto.tfvars
#
. setup.sh
```

## cleanup
```bash
. cleanup.sh
```

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

| Name | Version |
|------|---------|
| terraform | ~> 0.14.0 |
| vsphere | ~> 1.12.0 |

## Providers

| Name | Version |
|------|---------|
| random | n/a |
| vsphere | ~> 1.12.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| atc\_config | instance configuration for atc | `map` | <pre>{<br>  "east": {<br>    "bigip-01": {<br>      "adminUserName": "admin",<br>      "as3Version": "3.22.1",<br>      "cfVersion": "1.5.0",<br>      "dnsServer": "        \"192.168.2.251\",\n        \"8.8.8.8\"\n",<br>      "dnsSuffix": "domain.com",<br>      "doVersion": "1.15.0",<br>      "domain": "vin-lab.com",<br>      "externalGateway": "192.168.1.254",<br>      "fastVersion": "1.4.0",<br>      "initVersion": "1.1.0",<br>      "internalGateway": "192.168.2.254",<br>      "mgmtIp": "192.168.20.54",<br>      "mgmt_gw": "192.168.20.254",<br>      "mgmt_netmask": "24",<br>      "name": "cis-east",<br>      "ntpServerList": "        \"0.pool.ntp.org\",\n        \"1.pool.ntp.org\",\n        \"2.pool.ntp.org\"\n",<br>      "onboard_log": "/var/log/startup-script.log",<br>      "provisioning": "        \"avr\": \"none\",\n        \"ltm\": \"nominal\",\n        \"asm\": \"none\",\n        \"apm\": \"none\",\n        \"afm\": \"none\",\n        \"gtm\": \"none\"\n",<br>      "timeZone": "EDT",<br>      "tsVersion": "1.14.0",<br>      "vlanExternalInterface": "1.1",<br>      "vlanExternalIp": "192.168.1.54/24",<br>      "vlanExternalTag": "4094",<br>      "vlanExternalTagging": "true",<br>      "vlanHaInterface": "1.3",<br>      "vlanHaIp": "192.168.3.54/24",<br>      "vlanHaTag": "4092",<br>      "vlanHaTagging": "true",<br>      "vlanInternalInterface": "1.2",<br>      "vlanInternalIp": "192.168.2.54/24",<br>      "vlanInternalTag": "4093",<br>      "vlanInternalTagging": "true"<br>    },<br>    "bigip-02": {<br>      "adminUserName": "admin",<br>      "as3Version": "3.22.1",<br>      "cfVersion": "1.5.0",<br>      "dnsServer": "        \"192.168.2.251\",\n        \"8.8.8.8\"\n",<br>      "dnsSuffix": "domain.com",<br>      "doVersion": "1.15.0",<br>      "domain": "vin-lab.com",<br>      "externalGateway": "192.168.1.254",<br>      "fastVersion": "1.4.0",<br>      "initVersion": "1.1.0",<br>      "internalGateway": "192.168.2.254",<br>      "mgmtIp": "192.168.20.55",<br>      "mgmt_gw": "192.168.20.254",<br>      "mgmt_netmask": "24",<br>      "name": "cis-east",<br>      "ntpServerList": "        \"0.pool.ntp.org\",\n        \"1.pool.ntp.org\",\n        \"2.pool.ntp.org\"\n",<br>      "onboard_log": "/var/log/startup-script.log",<br>      "provisioning": "        \"avr\": \"none\",\n        \"ltm\": \"nominal\",\n        \"asm\": \"none\",\n        \"apm\": \"none\",\n        \"afm\": \"none\",\n        \"gtm\": \"none\"\n",<br>      "timeZone": "EDT",<br>      "tsVersion": "1.14.0",<br>      "vlanExternalInterface": "1.1",<br>      "vlanExternalIp": "192.168.1.55/24",<br>      "vlanExternalTag": "4094",<br>      "vlanExternalTagging": "true",<br>      "vlanHaInterface": "1.3",<br>      "vlanHaIp": "192.168.3.55/24",<br>      "vlanHaTag": "4092",<br>      "vlanHaTagging": "true",<br>      "vlanInternalInterface": "1.2",<br>      "vlanInternalIp": "192.168.2.55/24",<br>      "vlanInternalTag": "4093",<br>      "vlanInternalTagging": "true"<br>    }<br>  },<br>  "west": {<br>    "bigip-01": {<br>      "adminUserName": "admin",<br>      "as3Version": "3.22.1",<br>      "cfVersion": "1.5.0",<br>      "dnsServer": "        \"192.168.2.251\",\n        \"8.8.8.8\"\n",<br>      "dnsSuffix": "domain.com",<br>      "doVersion": "1.15.0",<br>      "domain": "vin-lab.com",<br>      "externalGateway": "192.168.1.254",<br>      "fastVersion": "1.4.0",<br>      "initVersion": "1.1.0",<br>      "internalGateway": "192.168.2.254",<br>      "mgmtIp": "192.168.20.56",<br>      "mgmt_gw": "192.168.20.254",<br>      "mgmt_netmask": "24",<br>      "name": "cis-west",<br>      "ntpServerList": "        \"0.pool.ntp.org\",\n        \"1.pool.ntp.org\",\n        \"2.pool.ntp.org\"\n",<br>      "onboard_log": "/var/log/startup-script.log",<br>      "provisioning": "        \"avr\": \"none\",\n        \"ltm\": \"nominal\",\n        \"asm\": \"none\",\n        \"apm\": \"none\",\n        \"afm\": \"none\",\n        \"gtm\": \"none\"\n",<br>      "timeZone": "EDT",<br>      "tsVersion": "1.14.0",<br>      "vlanExternalInterface": "1.1",<br>      "vlanExternalIp": "192.168.1.56/24",<br>      "vlanExternalTag": "4094",<br>      "vlanExternalTagging": "true",<br>      "vlanHaInterface": "1.3",<br>      "vlanHaIp": "192.168.3.56/24",<br>      "vlanHaTag": "4092",<br>      "vlanHaTagging": "true",<br>      "vlanInternalInterface": "1.2",<br>      "vlanInternalIp": "192.168.2.56/24",<br>      "vlanInternalTag": "4093",<br>      "vlanInternalTagging": "true",<br>      "vm_template": "BIGIP-15.1.2-0.0.9.ALL"<br>    },<br>    "bigip-02": {<br>      "adminUserName": "admin",<br>      "as3Version": "3.22.1",<br>      "cfVersion": "1.5.0",<br>      "datastore": "synology_ssd",<br>      "disk": 80,<br>      "dnsServer": "        \"192.168.2.251\",\n        \"8.8.8.8\"\n",<br>      "dnsSuffix": "domain.com",<br>      "doVersion": "1.15.0",<br>      "domain": "vin-lab.com",<br>      "externalGateway": "192.168.1.254",<br>      "fastVersion": "1.4.0",<br>      "initVersion": "1.1.0",<br>      "internalGateway": "192.168.2.254",<br>      "mgmtIp": "192.168.20.57",<br>      "mgmt_gw": "192.168.20.254",<br>      "mgmt_netmask": "24",<br>      "name": "cis-west",<br>      "ntpServerList": "        \"0.pool.ntp.org\",\n        \"1.pool.ntp.org\",\n        \"2.pool.ntp.org\"\n",<br>      "onboard_log": "/var/log/startup-script.log",<br>      "provisioning": "        \"avr\": \"none\",\n        \"ltm\": \"nominal\",\n        \"asm\": \"none\",\n        \"apm\": \"none\",\n        \"afm\": \"none\",\n        \"gtm\": \"none\"\n",<br>      "timeZone": "EDT",<br>      "tsVersion": "1.14.0",<br>      "vlanExternalInterface": "1.1",<br>      "vlanExternalIp": "192.168.1.57/24",<br>      "vlanExternalTag": "4094",<br>      "vlanExternalTagging": "true",<br>      "vlanHaInterface": "1.3",<br>      "vlanHaIp": "192.168.3.57/24",<br>      "vlanHaTag": "4092",<br>      "vlanHaTagging": "true",<br>      "vlanInternalInterface": "1.2",<br>      "vlanInternalIp": "192.168.2.57/24",<br>      "vlanInternalTag": "4093",<br>      "vlanInternalTagging": "true",<br>      "vm_cpu": "4",<br>      "vm_ram": "6144",<br>      "vm_template": "BIGIP-15.1.2-0.0.9.ALL"<br>    }<br>  }<br>}</pre> | no |
| bigip\_admin\_password | bigip web gui password | `string` | `""` | no |
| bigip\_root\_password | bigip ssh password | `string` | `""` | no |
| dnsServerList | n/a | `list` | <pre>[<br>  "192.168.2.251",<br>  "8.8.8.8"<br>]</pre> | no |
| dnsServerListEast | ====================# BIG-IP config      # ====================# | `list` | <pre>[<br>  "192.168.2.251",<br>  "8.8.8.8"<br>]</pre> | no |
| dnsServerListWest | n/a | `list` | <pre>[<br>  "192.168.2.251",<br>  "8.8.8.8"<br>]</pre> | no |
| license1 | n/a | `string` | `"xxx-xxx1"` | no |
| license2 | n/a | `string` | `"xxx-xxx2"` | no |
| license3 | n/a | `string` | `"xxx-xxx3"` | no |
| license4 | n/a | `string` | `"xxx-xxx4"` | no |
| networks | Map of network configuration should match vmware network names | `map(any)` | <pre>{<br>  "east": {<br>    "network1": "192.168.20.0/24_mgmt_vlan20",<br>    "network2": "192.168.1.0",<br>    "network3": "any",<br>    "network4": "192.168.2.0"<br>  },<br>  "west": {<br>    "network1": "192.168.20.0/24_mgmt_vlan20",<br>    "network2": "192.168.1.0",<br>    "network3": "any",<br>    "network4": "192.168.2.0"<br>  }<br>}</pre> | no |
| vm\_bigip\_cpu | Number of vCPU for the vSphere virtual machines | `number` | `4` | no |
| vm\_bigip\_disk\_size | Amount of disk in GB for the vSphere virtual machines (example: 76) | `number` | `76` | no |
| vm\_bigip\_folder\_name | The name of the vSphere virtual machines folder where the instance lives | `string` | `"cis"` | no |
| vm\_bigip\_memory | Amount of RAM for the vSphere virtual machines (example: 4096) | `number` | `6144` | no |
| vm\_datastore1 | Datastore used for the vSphere virtual machines | `any` | n/a | yes |
| vm\_datastore2 | Datastore used for the vSphere virtual machines | `any` | n/a | yes |
| vm\_linked\_clones | "use linked clones for development, set to false for non development deployments.<br>  Note: disk size must match the source template exactly in this mode" | `bool` | `false` | no |
| vm\_name | n/a | `string` | `"cis"` | no |
| vm\_template\_bigip\_name | template name to use for bigip instances | `any` | n/a | yes |
| vsphere\_cluster | vSphere cluster | `string` | `"BladeCenter"` | no |
| vsphere\_datacenter | vSphere datacenter | `string` | `"vin-lab.com"` | no |
| vsphere\_folder\_development | vSphere folder development | `string` | `"development"` | no |
| vsphere\_folder\_production | vSphere folder production | `string` | `"production"` | no |
| vsphere\_folder\_staging | vSphere folder staging | `string` | `"staging"` | no |
| vsphere\_password | vSphere password | `any` | n/a | yes |
| vsphere\_unverified\_ssl | Is the vCenter using a self signed certificate (true/false) | `string` | `"true"` | no |
| vsphere\_user | vSphere user name | `string` | `"svc-terraform@vinlab.com"` | no |
| vsphere\_vcenter | vCenter server FQDN or IP | `string` | `"192.168.3.10"` | no |

## Outputs

| Name | Description |
|------|-------------|
| east | n/a |
| west | n/a |

<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
