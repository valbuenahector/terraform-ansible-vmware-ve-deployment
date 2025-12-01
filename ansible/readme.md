# ansible


## test  dynamic ansible inventory
ansible-inventory -i vin-lab.vmware.yml --list
## test static inventory
ansible-playbook playbooks/test.yml

## setup bigip
ansible-playbook playbooks/bigip.yml

## setup cis
ansible-playbook playbooks/cis.yml
