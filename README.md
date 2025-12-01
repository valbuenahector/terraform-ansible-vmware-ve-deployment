# citi-poc
DO->LTM->AS3->TS

## Prepare vSphere OVA Template

https://clouddocs.f5.com/cloud/public/v1/vmware/vmware_setup.html#deploy-big-ip-virtual-edition-in-esxi

Login and delete the REST ID, SSH keys, etc. per the article : https://support.f5.com/csp/article/K44134742

```bash
rm -f /config/f5-rest-device-id
rm -f /config/ssh/ssh_host_*
rm -f /shared/ssh/ssh_host_*
rm -f /config/bigip.license
echo 'root:pleaseUseVault123!!' | chpasswd
echo 'admin:pleaseUseVault123!!' | chpasswd
cat > /root/.ssh/authorized_keys <<EOF
ssh-rsa ABGHS YOUR PUBLIC KEY HERE
EOF
shutdown -h now
```
## Linked clones

For development it is recommended to create a single vm snapshot, after creating and preparing the virtual machine template.
this will also need the vm_linked_clones variable set to true and target disk size should match the source template exactly.
this will significantly reduce deployment times while testing.

## Terraform

```bash
cp admin.auto.tfvars.example admin.auto.tfvars
# MODIFY admin.auto.tfvars TO YOUR SETTINGS
. setup.sh
```
