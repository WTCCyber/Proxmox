#!/bin/bash
# Section M: Test/Recover from Server Failure
# This script documents the server failure simulation and recovery process

echo "======================================"
echo "Section M: Test Server Failure"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
NODE_A_IP="10.10.9.x"
IDRAC_NODE_A="10.10.9.a"  # Update with actual iDRAC IP for Node A
VM_ID="9001"
# ==========================================

echo "Server Failure Simulation"
echo "======================="
echo ""

echo "IMPORTANT: This test simulates a node failure"
echo "============================================="
echo ""
echo "The HA system should automatically:"
echo "  1. Detect node A is offline"
echo "  2. Migrate VM to another node"
echo "  3. Restart VM on healthy node"
echo ""

read -p "Continue with server failure test? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

echo ""
echo "Pre-Test Verification"
echo "===================="
echo ""
echo "Before simulating failure, verify:"
echo ""
echo "1. HA is enabled on VM $VM_ID"
echo "2. VM is running on Node A"
echo "3. All cluster nodes are healthy"
echo ""

echo ""
echo "Checking cluster status..."
echo ""

# Ping Node A to verify connectivity before we shut it down
if ping -c 1 "$NODE_A_IP" &> /dev/null; then
    echo "✓ Node A is currently online"
    
    echo ""
    echo "Cluster members:"
    ssh "root@$NODE_A_IP" "pvecm status 2>/dev/null | head -20" || echo "Cannot reach via SSH"
    
    echo ""
    echo "HA status:"
    ssh "root@$NODE_A_IP" "ha-manager status 2>/dev/null | head -20" || echo "Cannot reach via SSH"
else
    echo "⚠ Node A appears unreachable"
fi

echo ""
echo "=========================================="
echo "Step 1: POWER OFF NODE A"
echo "=========================================="
echo ""

echo "Shut down Node A using one of these methods:"
echo ""
echo "Method 1: SSH Direct Shutdown (immediate)"
echo "  ssh root@$NODE_A_IP"
echo "  shutdown -h now"
echo ""
echo "Method 2: iDRAC Power Off (more realistic failure)"
echo "  1. Open iDRAC console: https://$IDRAC_NODE_A"
echo "  2. Navigate to: Power Control --> Power Off"
echo "  3. Confirm power off"
echo ""
echo "Method 3: Force Power Off"
echo "  ssh root@$NODE_A_IP"
echo "  systemctl poweroff"
echo ""

read -p "Press Enter after powering off Node A: " -r

echo ""
echo "=========================================="
echo "Step 2: MONITOR FAILOVER"
echo "=========================================="
echo ""

echo "Observation period: 2-3 minutes"
echo ""
echo "During this time, the HA system will:"
echo "  1. Notice Node A is offline (watch timeout: ~30 seconds)"
echo "  2. Trigger failover procedures"
echo "  3. Start VM $VM_ID on Node B or Node C"
echo ""
echo "Monitor from a different node or workstation:"
echo ""
echo "SSH to Node B (or verify via Web UI):"
echo "  ssh root@[Node-B-IP]"
echo "  qm list"
echo ""
echo "Wait for VM to appear on another node..."
sleep 2

echo ""
echo "=========================================="
echo "Step 3: Verify VM is Running on New Node"
echo "=========================================="
echo ""

echo "After waiting, check VM status:"
echo ""
echo "From Node B:"
echo "  ssh root@10.10.9.y"
echo "  qm status $VM_ID"
echo ""

echo "Or from Node C:"
echo "  ssh root@10.10.9.z"
echo "  qm status $VM_ID"
echo ""

echo "Expected result:"
echo "  qm status $VM_ID"
echo "  status: running"
echo ""

echo ""
echo "=========================================="
echo "Step 4: Verify Ceph Health"
echo "=========================================="
echo ""

echo "Connect to a healthy node and check Ceph:"
echo ""
echo "  ssh root@10.10.9.y"
echo "  ceph -s"
echo ""

echo "Expected output:"
echo "  - HEALTH_WARN (one monitor is offline)"
echo "  - 2 Mons in quorum (out of 3)"
echo "  - 1 Mgr active"
echo "  - 3 OSDs (1 down, 2 up)"
echo ""

echo ""
echo "=========================================="
echo "Step 5: Restore Node A"
echo "=========================================="
echo ""

echo "When ready, restore Node A to service:"
echo ""
echo "Option 1: Via iDRAC"
echo "  1. Open iDRAC console: https://$IDRAC_NODE_A"
echo "  2. Navigate to: Power Control --> Power On"
echo ""
echo "Option 2: Press physical power button"
echo ""

echo "Wait for Node A to boot and rejoin cluster (5-10 minutes)"
echo ""

echo ""
echo "=========================================="
echo "Step 6: Verify System Recovery"
echo "=========================================="
echo ""

echo "After Node A comes back online:"
echo ""
echo "Check cluster status:"
echo "  ssh root@10.10.9.x"
echo "  pvecm status"
echo ""

echo "Check Ceph health:"
echo "  ceph -s"
echo ""

echo "Expected:"
echo "  - All 3 nodes in cluster"
echo "  - All 3 monitors in quorum"
echo "  - HEALTH_OK"
echo ""

echo "VM may be on Node B or C, or have been migrated back to Node A"
echo ""

echo ""
echo "======================================"
echo "Server Failure Test Complete"
echo "======================================"
echo ""
echo "Next: Run N_Restore_VM_from_Backup.sh"
