#!/bin/sh
set -e

# Configuration (shared with provision-up.sh)
MASTER=k8s-master
NODE1=k8s-node1
NODE2=k8s-node2
NODES="$MASTER $NODE1 $NODE2"

SSH_DIR=./ssh
KNOWN_HOSTS_FILE=${SSH_DIR}/known_hosts
ANSIBLE_DIR=./provision/ansible
INVENTORY_DIR=${ANSIBLE_DIR}/inventory

# Helper functions
vm_exists() {
    multipass list | grep -q "^$1"
}

delete_vm_if_exists() {
    vm_name=$1
    if vm_exists "$vm_name"; then
        echo "🗑️  Deleting VM: $vm_name"
        multipass delete "$vm_name"
    else
        echo "✓ VM $vm_name doesn't exist, skipping"
    fi
}

# Delete VMs
echo "🧹 Deleting VMs..."
for vm in $NODES; do
    delete_vm_if_exists "$vm"
done

# Purge deleted VMs
echo "🗑️  Purging deleted VMs..."
multipass purge

# Clean up generated files
echo "🧽 Cleaning up generated files..."
if [ -f "$INVENTORY_DIR/hosts.generated.yaml" ]; then
    echo "  Removing hosts.generated.yaml"
    rm -f "$INVENTORY_DIR/hosts.generated.yaml"
fi
if [ -f "$KNOWN_HOSTS_FILE" ]; then
    echo "  Removing known_hosts"
    rm -f "$KNOWN_HOSTS_FILE"
fi
# Clean up old inventory.yaml if it exists
if [ -f "$ANSIBLE_DIR/inventory.yaml" ]; then
    echo "  Removing old inventory.yaml"
    rm -f "$ANSIBLE_DIR/inventory.yaml"
fi

echo "✅ Deprovision complete"