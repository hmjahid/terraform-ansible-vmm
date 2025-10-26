sudo rm -f /var/lib/libvirt/images/vm1.qcow2
sudo rm -f /var/lib/libvirt/images/vm2.qcow2
sudo rm -f /tmp/ubuntu-base.img

terraform destroy
rm -rf .terraform
rm terraform.tfstate*
