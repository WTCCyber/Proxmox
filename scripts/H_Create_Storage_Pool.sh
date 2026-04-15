#!/bin/bash
# Section H: Create Ceph Storage Pool
# This script provides guidance for creating Ceph RBD storage pool
#
# Part 1: Web UI configuration for pool creation
# Part 2: Command line verification and benchmarking

echo "======================================"
echo "Section H: Create Ceph Storage Pool"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
NODE_A_IP="10.10.9.x"
POOL_NAME="rbd"
POOL_SIZE="3"
# ==========================================

echo "IMPORTANT: Perform these steps on Node A Web UI"
echo "=============================================="
echo ""

echo "Step 1: Create RBD Storage Pool"
echo "-------------------------------"
echo ""
echo "1. Open ProxMox Web UI: https://$NODE_A_IP:8006"
echo "2. Navigate to: Datacenter --> Node A --> Ceph --> Pools"
echo "3. Click 'Create' button"
echo "4. In the Pool creation dialog:"
echo ""
echo "   Pool Settings:"
echo "     - Name: $POOL_NAME"
echo "     - Size: $POOL_SIZE"
echo "     - Min. Size: 2"
echo "     - PG Autoscaler Mode: on"
echo "     - Add as Storage: ✓ (checked)"
echo ""
echo "5. Click 'Create' to confirm"
echo ""
echo "6. Wait for pool creation to complete (~2-3 minutes)"
echo ""

echo ""
echo "Step 2: Verify Ceph Health"
echo "-------------------------"
echo ""
echo "After pool creation, SSH to Node A and verify:"
echo ""

# Create a script snippet for manual execution
cat << 'EOF'
  ssh root@NODE_A_IP
  
  Check cluster status:
    ceph -s
    
  Expected output:
    - Should show 'HEALTH_OK' (or HEALTH_WARN is acceptable)
    - Shows cluster size and usage
    - Shows 3 OSDs 'up and in'
    - Shows 1 pool (rbd) with replica size 3

EOF

echo ""
echo "Step 3: Benchmark the RBD Pool"
echo "------------------------------"
echo ""
echo "Run this command to test pool performance:"
echo ""
echo "  ssh root@$NODE_A_IP"
echo "  rados bench -p $POOL_NAME 7 write"
echo ""
echo "Expected output:"
echo "  - Shows write throughput (~50-200 MB/s depending on hardware)"
echo "  - Completes after 7 seconds"
echo ""

echo ""
echo "Optional: Cleanup benchmark objects (free space)"
echo "  rados -p $POOL_NAME cleanup"
echo ""

echo ""
echo "Step 4: Verify Storage in ProxMox"
echo "--------------------------------"
echo ""
echo "1. In ProxMox Web UI, navigate to:"
echo "   Datacenter --> Storage"
echo ""
echo "2. The RBD storage should be listed:"
echo "   - Type: RBD (RADOS Block Device)"
echo "   - Content: Disk images, Snapshots"
echo "   - Size shows available pool capacity"
echo ""

echo ""
echo "======================================"
echo "Storage Pool Configuration Complete"
echo "======================================"
echo ""
echo "Next: Run I_Deploy_VM.sh"
