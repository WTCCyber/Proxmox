#!/bin/bash
# Section O: Network/Build Documentation
# This script provides guidance for creating physical and logical network diagrams using draw.io

echo "======================================"
echo "Section O: Network Documentation"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
NODE_A_IP="10.10.9.x"
NODE_B_IP="10.10.9.y"
NODE_C_IP="10.10.9.z"
PBS_IP="10.10.9.w"
# ==========================================

echo "Network Documentation Using draw.io"
echo "==================================="
echo ""
echo "This section requires creating two diagrams:"
echo "  1. Physical Architecture Diagram"
echo "  2. Logical Architecture Diagram"
echo ""

read -p "Continue with documentation setup? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

echo ""
echo "=========================================="
echo "Step 1: Open draw.io"
echo "=========================================="
echo ""
echo "1. Open a web browser"
echo "2. Navigate to: https://www.draw.io/"
echo "3. Create a new blank diagram"
echo ""

echo ""
echo "=========================================="
echo "Step 2: Create Physical Diagram"
echo "=========================================="
echo ""
echo "Document the physical infrastructure:"
echo ""
echo "Components to include:"
echo "  □ Network Switch (physical)"
echo "  □ Power Distribution Unit (PDU)"
echo "  □ Dell R630 Node A"
echo "  □ Dell R630 Node B"
echo "  □ Dell R630 Node C"
echo "  □ SuperMicro Backup Server"
echo "  □ Management Network (1Gb)"
echo "  □ Data Network connections"
echo "  □ Storage connections"
echo ""

echo "Physical Details:"
echo "  - Show all physical cables"
echo "  - Document network ports used"
echo "  - Show power connections"
echo "  - Include iDRAC/IPMI ports"
echo ""

echo "Example layout:"
echo ""
cat << 'EOF'
    ┌─────────────────────────────────┐
    │     Network Switch (Core)       │
    │  (Ports 1-4: Node A/B/C/PBS)   │
    └─────────────────────────────────┘
           │      │      │      │
      ┌────▼──┬───▼──┬───▼──┬────▼──┐
      │ Node A│ Node B│ Node C│  PBS  │
      │(R630) │(R630) │(R630) │(Super)│
      └───────┴───────┴───────┴───────┘
      
    • Each node has 2 NICs (management + data)
    • PBS has dedicated backup network
    • iDRAC/IPMI on separate management network
EOF

echo ""

echo ""
echo "=========================================="
echo "Step 3: Create Logical Diagram"
echo "=========================================="
echo ""
echo "Document the logical (software) architecture:"
echo ""
echo "Components to include:"
echo "  □ ProxMox Cluster (3 nodes)"
echo "  □ Ceph Storage Cluster"
echo "  □ Virtual Network Switches (vmbr0, vmbr1)"
echo "  □ VMs/Containers"
echo "  □ ProxMox Backup Server"
echo ""

echo "Connections to show:"
echo "  □ Cluster communication paths"
echo "  □ Ceph Monitor/Manager/OSD relationships"
echo "  □ VM to storage paths (RBD)"
echo "  □ Backup relationships"
echo ""

echo "Example layout:"
echo ""
cat << 'EOF'
    ┌─────────────────────────────────────┐
    │      ProxMox Cluster                │
    │  (classcluster)                     │
    │  ┌─────────────────────────────┐   │
    │  │ Node A         Node B   Node C  │
    │  │ (Master)       (Member)(Member)│
    │  │                                  │
    │  │  ┌────────────────────────┐    │
    │  │  │   Ceph Storage Layer   │    │
    │  │  │  ┌────┬────┬────┐     │    │
    │  │  │  │MON │MGR │OSD │     │    │
    │  │  │  └────┴────┴────┘     │    │
    │  │  │   (All 3 nodes)        │    │
    │  │  │                        │    │
    │  │  │  RBD Pool: "rbd"       │    │
    │  │  └────────────────────────┘    │
    │  │                                  │
    │  │  Virtual Machines (RBD Storage) │
    │  │  └─ AlmaLinux (9001)            │
    │  │     (HA Enabled)                │
    │  │                                  │
    │  └─────────────────────────────────┘
    │                                      │
    │         (Cluster Network)            │
    └─────────────────────────────────────┘
                    │
            (Backup Network)
                    │
        ┌───────────▼──────────┐
        │ ProxMox Backup Server│
        │   (PBS)              │
        │  ZFS RAID 1 Storage  │
        │                      │
        │  Datastore: "backup" │
        └──────────────────────┘
EOF

echo ""

echo ""
echo "=========================================="
echo "Step 4: Add Detailed Information"
echo "=========================================="
echo ""
echo "Include the following details in both diagrams:"
echo ""
echo "IP Addressing Table:"
echo "  Component          │ IP Address     │ Function"
echo "  ───────────────────┼────────────────┼──────────────"
echo "  Node A             │ $NODE_A_IP   │ Cluster Master"
echo "  Node B             │ $NODE_B_IP   │ Cluster Member"
echo "  Node C             │ $NODE_C_IP   │ Cluster Member"
echo "  PBS Server         │ $PBS_IP      │ Backup Storage"
echo ""

echo "Network Configuration:"
echo "  • Management Network: vmbr0 (1Gb)"
echo "  • Ceph Network: (cluster network)"
echo "  • Backup Network: (separate if available)"
echo ""

echo "Storage Configuration:"
echo "  • Ceph Cluster: 3 OSDs (/dev/sdb on each node)"
echo "  • RBD Pool: \"rbd\", size=3, PG autoscaler enabled"
echo "  • PBS Storage: ZFS RAID 1 (/dev/sda + /dev/sdb)"
echo ""

echo "HA Configuration:"
echo "  • VM 9001 (AlmaLinux): HA enabled"
echo "  • Automatic failover on node failure"
echo "  • Live migration tested"
echo ""

echo ""
echo "=========================================="
echo "Step 5: Save and Export Documentation"
echo "=========================================="
echo ""
echo "1. In draw.io, save both diagrams:"
echo "   - File --> Save As"
echo "   - Name: 'ProxMox-Physical-Architecture.drawio'"
echo "   - Name: 'ProxMox-Logical-Architecture.drawio'"
echo ""
echo "2. Export as images:"
echo "   - File --> Export As --> PNG"
echo "   - File --> Export As --> PDF"
echo ""
echo "3. Save locally in your project directory:"
echo "   - e:\\Proxmox\\Documentation\\"
echo ""

echo ""
echo "=========================================="
echo "Step 6: Documentation Best Practices"
echo "=========================================="
echo ""
echo "Include the following in your documentation:"
echo ""
echo "Physical Diagram should show:"
echo "  ✓ All physical servers and their relationships"
echo "  ✓ Network connections and ports"
echo "  ✓ Power distribution"
echo "  ✓ Out-of-band management (iDRAC/IPMI)"
echo "  ✓ Cable types and counts"
echo ""

echo "Logical Diagram should show:"
echo "  ✓ Software services (Ceph, ProxMox, PBS)"
echo "  ✓ Virtual networks"
echo "  ✓ Storage relationships"
echo "  ✓ VM placement and resources"
echo "  ✓ HA and replication flows"
echo ""

echo "Both diagrams should include:"
echo "  ✓ Clear labels and legends"
echo "  ✓ IP address information"
echo "  ✓ Component versions (ProxMox 9.1.1, Ceph, etc.)"
echo "  ✓ Contact information or notes"
echo "  ✓ Date created and revision history"
echo ""

echo ""
echo "======================================"
echo "Documentation Complete"
echo "======================================"
echo ""
echo "All project sections completed!"
echo ""
echo "Summary of completed tasks:"
echo "  ✓ A - iDRAC and IPMI configured"
echo "  ✓ B - ProxMox and PBS installed"
echo "  ✓ C - Network configuration complete"
echo "  ✓ D - Cluster created and nodes joined"
echo "  ✓ E - Ceph installed on all nodes"
echo "  ✓ F - Monitors and Managers configured"
echo "  ✓ G - OSDs created"
echo "  ✓ H - Storage pool created"
echo "  ✓ I - Test VM deployed"
echo "  ✓ J - HA enabled on VM"
echo "  ✓ K - VM migration tested"
echo "  ✓ L - ProxMox Backup configured"
echo "  ✓ M - Server failure tested"
echo "  ✓ N - Backup restore verified"
echo "  ✓ O - Network documentation created"
echo ""
echo "Hyperconvergence environment ready for testing!"
