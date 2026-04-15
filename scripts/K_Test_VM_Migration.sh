#!/bin/bash
# Section K: Test VM Migration
# This script performs a live migration of the test VM from Node A to Node B
#
# USAGE: ./K_Test_VM_Migration.sh

echo "======================================"
echo "Section K: Test VM Migration"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
NODE_A_IP="10.10.9.x"
NODE_B_IP="10.10.9.y"
NODE_B_NAME="nsr#p#n#b"  # Update with actual Node B hostname
VM_ID="9001"
# ==========================================

echo "VM Migration Test Setup"
echo "======================"
echo ""
echo "Source Node: Node A ($NODE_A_IP)"
echo "Target Node: Node B ($NODE_B_IP)"
echo "VM ID: $VM_ID"
echo ""

read -p "Continue with VM migration test? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

echo ""
echo "Step 1: Verify VM is Running on Node A"
echo "------------------------------------"
echo ""

if ! ping -c 1 "$NODE_A_IP" &> /dev/null; then
    echo "✗ Cannot reach Node A at $NODE_A_IP"
    exit 1
fi
echo "✓ Connected to Node A"

echo ""
echo "Checking VM status..."
echo ""

ssh "root@$NODE_A_IP" "qm status $VM_ID" 2>/dev/null

echo ""

echo "Step 2: Pre-Migration Checklist"
echo "------------------------------"
echo ""
echo "Verify the following before migration:"
echo ""
echo "1. VM must have HA enabled"
echo "2. All three nodes must be in cluster"
echo "3. Ceph storage must be healthy"
echo ""

echo "Checking cluster status..."
ssh "root@$NODE_A_IP" "pvecm status" 2>/dev/null

echo ""
echo "Checking Ceph health..."
ssh "root@$NODE_A_IP" "ceph -s" 2>/dev/null

echo ""

echo "Step 3: Perform Live Migration"
echo "-----------------------------"
echo ""
echo "Migrating VM $VM_ID to $NODE_B_NAME..."
echo ""
echo "Executing: qm migrate $VM_ID $NODE_B_NAME"
echo ""

ssh "root@$NODE_A_IP" "qm migrate $VM_ID $NODE_B_NAME" 2>/dev/null

MIGRATION_RESULT=$?

if [ $MIGRATION_RESULT -eq 0 ]; then
    echo "✓ Migration completed successfully"
else
    echo "⚠ Migration may require manual intervention or additional steps"
    echo "  SSH to Node A and run:"
    echo "    ssh root@$NODE_A_IP"
    echo "    qm migrate $VM_ID $NODE_B_NAME"
fi

echo ""

echo "Step 4: Verify Migration Status"
echo "------------------------------"
echo ""
echo "Waiting for migration to complete..."
sleep 5

echo ""
echo "Checking VM status on Node A..."
ssh "root@$NODE_A_IP" "qm status $VM_ID" 2>/dev/null

echo ""
echo "Checking VM on Target Node (Node B)..."
if ! ping -c 1 "$NODE_B_IP" &> /dev/null; then
    echo "⚠ Cannot reach Node B at $NODE_B_IP"
else
    echo "✓ Connected to Node B"
    echo ""
    ssh "root@$NODE_B_IP" "qm list" 2>/dev/null | grep -E "(VMID|$VM_ID)" || echo "VM may not be visible yet"
fi

echo ""

echo "Step 5: Verify Ceph Storage"
echo "------------------------"
echo ""
echo "Ensure RBD storage is still healthy..."
echo ""

ssh "root@$NODE_A_IP" "ceph -s" 2>/dev/null | head -20

echo ""

echo "======================================"
echo "VM Migration Test Complete"
echo "======================================"
echo ""
echo "Expected Results:"
echo "  - VM successfully moved to $NODE_B_NAME"
echo "  - VM remains running (RUNNING status)"
echo "  - Ceph cluster health: HEALTH_OK"
echo ""

echo "Next: Run L_Configure_ProxMox_Backup.sh"
