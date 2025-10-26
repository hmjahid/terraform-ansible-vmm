🚀 Automating VM Deployment with Terraform & Ansible on Fedora!

I recently completed a project where I automated the provisioning of multiple virtual machines using Terraform and configured them with Ansible, all running on libvirt/KVM.

Highlights of the project:

Created multiple Linux VMs simultaneously with Terraform.

Configured networking with persistent NAT using virbr0.

Automated package updates and setups using Ansible playbooks.

Overcame challenges with libvirt network conflicts and transient bridges.

End-to-end fully reproducible environment for development and testing.

This project helped me dive deep into infrastructure-as-code, virtual networking, and automation workflows, making VM management faster and more reliable.

💡 Key learning: Proper handling of libvirt networks and DHCP bridges is crucial for Terraform automation to work seamlessly.

I’m excited to keep building and sharing more DevOps automation projects like this!

#DevOps #Terraform #Ansible #Libvirt #Linux #Automation #InfrastructureAsCode