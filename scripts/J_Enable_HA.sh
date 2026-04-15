#!/bin/bash
# Section J: Enable High Availability (HA)
# This script enables HA on the AlmaLinux test VM
#
# USAGE: ./J_Enable_HA.sh

echo "======================================"
echo "Section J: Enable High Availability"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
NODE_A_IP="10.10.9.x"
VM_ID="9001"
# ==========================================

echo "High Availability (HA) Configuration"
echo "===================================="
echo ""
echo "Node A IP: $NODE_A_IP"
echo "VM ID: $VM_ID"
echo ""

read -p "Continue with HA setup? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

echo ""
echo "Step 1: Prepare VM for HA"
echo "------------------------"
echo ""
echo "Before enabling HA, remove any locally attached media (CD-ROM):"
echo ""
echo "1. Open ProxMox Web UI: https://$NODE_A_IP:8006"
echo "2. Navigate to VM: VM $VM_ID (nsr-test-99)"
echo "3. Click 'Hardware' tab"
echo "4. If CD/DVD Drive is present:"
echo "   - Select 'CD/DVD Drive (ide2)'"
echo "   - Click 'Remove' button"
echo "   - Confirm removal"
echo ""
echo "5. Power off the VM:"
echo "   - Click 'Shutdown' button (top right)"
echo "   - Wait for shutdown to complete"
echo ""

echo ""
echo "Step 2: Enable HA via ha-manager"
echo "-------------------------------"
echo ""

# Test connectivity
if ! ping -c 1 "$NODE_A_IP" &> /dev/null; then
    echo "✗ Cannot reach Node A at $NODE_A_IP"
    exit 1
fi
echo "✓ Connected to Node A"

echo ""
echo "Executing: ha-manager add vm:$VM_ID"
echo ""

ssh "root@$NODE_A_IP" "ha-manager add vm:$VM_ID" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✓ HA enabled on VM $VM_ID"
else
    echo "⚠ Manual intervention may be needed"
    echo "  SSH to Node A and run:"
    echo "    ssh root@$NODE_A_IP"
    echo "    ha-manager add vm:$VM_ID"
fi

echo ""
sleep 2
echo ""

echo "Step 3: Check HA Status"
echo "---------------------"
echo ""
echo "Executing: ha-manager status"
echo ""

ssh "root@$NODE_A_IP" "ha-manager status" 2>/dev/null

if [ $? -eq 0 ]; then
    echo ""
    echo "Expected output:"
    echo "  - VM $VM_ID should be listed with status:"
    echo "    enabled, request state: started"
fi

echo ""
echo "Step 4: Start the VM"
echo "------------------"
echo ""
echo "Executing: qm start $VM_ID"
echo ""

ssh "root@$NODE_A_IP" "qm start $VM_ID" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✓ VM $VM_ID started"
else
    echo "⚠ Starting VM may require manual intervention"
    echo "  Use ProxMox Web UI or SSH and run:"
    echo "    ssh root@$NODE_A_IP"
    echo "    qm start $VM_ID"
fi

echo ""
sleep 3
echo ""

echo "Step 5: Verify HA Status"
echo "----------------------"
echo ""
echo "Executing: ha-manager status"
echo ""

ssh "root@$NODE_A_IP" "ha-manager status" 2>/dev/null

echo ""
echo "Expected final status:"
echo "  - VM $VM_ID should show: started"
echo ""

echo ""
echo "======================================"
echo "High Availability Enabled"
echo "======================================"
echo ""
echo "Next: Run K_Test_VM_Migration.sh"
