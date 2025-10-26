#!/bin/bash
set -e

echo "🧨 Destroying all VMs and cloud-init disks..."
terraform destroy -auto-approve

echo "🧹 Cleaning up temporary files..."
rm -f tfplan
rm -f ansible/inventory.ini

echo "✅ Cleanup complete!"
echo "All VMs and associated resources have been destroyed."