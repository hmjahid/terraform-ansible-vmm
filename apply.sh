#!/bin/bash
set -e


# VM_IMAGES_DIR="/var/lib/libvirt/images"
# BASE_IMAGE="$VM_IMAGES_DIR/ubuntu-base.qcow2"

# echo "Creating folder for VM disks..."
# sudo mkdir -p "$VM_IMAGES_DIR"

# # Download base image only if it doesn't exist
# if [ ! -f "$BASE_IMAGE" ]; then
#     echo "Downloading Ubuntu base image to $BASE_IMAGE..."
#     sudo wget -O "$BASE_IMAGE" https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img
# else
#     echo "Base image already exists at $BASE_IMAGE. Skipping download."
# fi

# # Create and resize VM1 disk if not already exists
# VM1_DISK="$VM_IMAGES_DIR/vm1.qcow2"
# if [ ! -f "$VM1_DISK" ]; then
#     echo "Creating and resizing VM1 disk..."
#     sudo qemu-img convert -f qcow2 -O qcow2 "$BASE_IMAGE" "$VM1_DISK"
#     sudo qemu-img resize "$VM1_DISK" 20G
# else
#     echo "VM1 disk already exists at $VM1_DISK. Skipping creation."
# fi

# # Create and resize VM2 disk if not already exists
# VM2_DISK="$VM_IMAGES_DIR/vm2.qcow2"
# if [ ! -f "$VM2_DISK" ]; then
#     echo "Creating and resizing VM2 disk..."
#     sudo qemu-img convert -f qcow2 -O qcow2 "$BASE_IMAGE" "$VM2_DISK"
#     sudo qemu-img resize "$VM2_DISK" 20G
# else
#     echo "VM2 disk already exists at $VM2_DISK. Skipping creation."
# fi

# echo "VM disks are ready!"





echo "🚀 Initializing Terraform..."
terraform init -input=false

echo "🧱 Planning infrastructure..."
terraform plan -out=tfplan -input=false

echo "⚙️ Applying infrastructure..."
terraform apply -input=false -auto-approve tfplan

echo "📦 Running Ansible playbook..."
sleep 40
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml

echo "✅ All done! VMs created, packages updated, and tools installed successfully."
