#!/bin/bash
# Section D: Join all Nodes to the Cluster
# This script creates a cluster and joins nodes B and C to Node A
#
# USAGE: ./D_Join_Cluster.sh
#
# Before running, update the CONFIGURATION SECTION below

echo "======================================"
echo "Section D: Join Nodes to Cluster"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
NODE_A_IP="10.10.9.x"
NODE_B_IP="10.10.9.y"
NODE_C_IP="10.10.9.z"
CLUSTER_NAME="classcluster"
ROOT_USER="root"
# ==========================================

echo "CLUSTER CONFIGURATION:"
echo "====================="
echo "Cluster Name: $CLUSTER_NAME"
echo "Node A (Master): $NODE_A_IP"
echo "Node B: $NODE_B_IP"
echo "Node C: $NODE_C_IP"
echo ""

read -p "Continue with cluster creation? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

echo ""
echo "Step 1: Creating cluster on Node A..."
echo "======================================"
echo ""

# Check connectivity to Node A
if ! ping -c 1 "$NODE_A_IP" &> /dev/null; then
    echo "✗ Cannot reach Node A at $NODE_A_IP"
    exit 1
fi
echo "✓ Connected to Node A"

# Create cluster on Node A
echo ""
echo "Executing: pvecm create $CLUSTER_NAME"
echo ""

ssh "$ROOT_USER@$NODE_A_IP" "pvecm create $CLUSTER_NAME" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✓ Cluster created successfully"
else
    echo "⚠ Cluster creation may require manual intervention"
    echo "  SSH to Node A and run manually:"
    echo "    ssh root@$NODE_A_IP"
    echo "    pvecm create $CLUSTER_NAME"
fi

echo ""
echo "Checking cluster status on Node A..."
echo "Executing: pvecm status"
echo ""

ssh "$ROOT_USER@$NODE_A_IP" "pvecm status" 2>/dev/null

echo ""
echo "Step 2: Joining Node B to cluster..."
echo "====================================="
echo ""

# Check connectivity to Node B
if ! ping -c 1 "$NODE_B_IP" &> /dev/null; then
    echo "✗ Cannot reach Node B at $NODE_B_IP"
else
    echo "✓ Connected to Node B"
    
    echo ""
    echo "Executing: pvecm add $NODE_A_IP"
    echo ""
    
    ssh "$ROOT_USER@$NODE_B_IP" "pvecm add $NODE_A_IP" 2>/dev/null
    
    if [ $? -eq 0 ]; then
        echo "✓ Node B joined cluster"
    else
        echo "⚠ Node B join may require manual intervention"
        echo "  SSH to Node B and run manually:"
        echo "    ssh root@$NODE_B_IP"
        echo "    pvecm add $NODE_A_IP"
    fi
fi

echo ""
sleep 2
echo ""

echo "Step 3: Joining Node C to cluster..."
echo "====================================="
echo ""

# Check connectivity to Node C
if ! ping -c 1 "$NODE_C_IP" &> /dev/null; then
    echo "✗ Cannot reach Node C at $NODE_C_IP"
else
    echo "✓ Connected to Node C"
    
    echo ""
    echo "Executing: pvecm add $NODE_A_IP"
    echo ""
    
    ssh "$ROOT_USER@$NODE_C_IP" "pvecm add $NODE_A_IP" 2>/dev/null
    
    if [ $? -eq 0 ]; then
        echo "✓ Node C joined cluster"
    else
        echo "⚠ Node C join may require manual intervention"
        echo "  SSH to Node C and run manually:"
        echo "    ssh root@$NODE_C_IP"
        echo "    pvecm add $NODE_A_IP"
    fi
fi

echo ""
sleep 2
echo ""

echo "Step 4: Final cluster status verification..."
echo "============================================="
echo ""

ssh "$ROOT_USER@$NODE_A_IP" "pvecm status" 2>/dev/null

echo ""
echo "======================================"
echo "Cluster Configuration Complete"
echo "======================================"
echo ""
echo "Expected cluster members: 3 (Node A, Node B, Node C)"
echo ""
echo "Verify via ProxMox Web UI:"
echo "  https://$NODE_A_IP:8006"
echo "  Datacenter --> Cluster (should show 3 nodes)"
echo ""

echo "Next: Run E_Install_Ceph.sh"
