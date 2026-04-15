#!/bin/bash
# Section B: Install ProxMox and ProxMox Backup Server (PBS)
# This script provides guidance for ProxMox installation
#
# Note: Installation requires physical/virtual console access
# This script serves as a checklist and documentation

echo "======================================"
echo "Section B: Install ProxMox and PBS"
echo "======================================"
echo ""

echo "DELL R630 SERVERS (ProxMox Installation):"
echo "=========================================="
echo ""
echo "Task 1.1: Install ProxMox on Dell R630 Node A"
echo "  Steps:"
echo "    1. Access iDRAC virtual console (use HTML5 plugin)"
echo "    2. Mount ProxMox 9.1.1 ISO from classroom download"
echo "    3. Boot from ISO"
echo "    4. Select installation target: /dev/sda (SSD)"
echo "    5. IMPORTANT: Do NOT use /dev/sdb (reserved for Ceph OSD)"
echo "    6. During install, use IP from IPAM 638,527document"
echo "    7. Set root password"
echo "    8. Complete installation"
echo ""

echo "Task 1.2: Install ProxMox on Dell R630 Node B"
echo "  Repeat Task 1.1 for Node B with Node B's IP from IPAM"
echo ""

echo "Task 1.3: Install ProxMox on Dell R630 Node C"
echo "  Repeat Task 1.1 for Node C with Node C's IP from IPAM"
echo ""

echo "SUPERMICRO SERVER (ProxMox Backup Server Installation):"
echo "========================================================"
echo ""
echo "Task 2.1: Install PBS on SuperMicro Server"
echo "  Note: IPMI is temperamental with ISO mounting, use USB"
echo ""
echo "  Steps:"
echo "    1. Insert provided USB Flash drive with PBS installer"
echo "    2. Access IPMI console (or direct connect)"
echo "    3. Boot from USB drive"
echo "    4. Start PBS installer"
echo "    5. Configure ZFS RAID 1 using both SSDs:"
echo "       - Select /dev/sda and /dev/sdb for RAID 1 volume"
echo "    6. During install, use IP from IPAM document for PBS"
echo "    7. Set root password"
echo "    8. Complete installation"
echo ""

echo "VERIFICATION:"
echo "============="
echo "After installation, verify each system is reachable:"
echo ""
echo "Dell R630s should be accessible via ProxMox Web UI:"
echo "  https://[Node-A-IP]:8006"
echo "  https://[Node-B-IP]:8006"
echo "  https://[Node-C-IP]:8006"
echo ""
echo "SuperMicro PBS should be accessible via PBS Web UI:"
echo "  https://[PBS-IP]:8007"
echo ""

# Placeholder for IPs - Update with your actual IPAM IPs
echo "Update the following with your actual IPAM IP addresses:"
echo "  Node A: 10.10.9.x"
echo "  Node B: 10.10.9.y"
echo "  Node C: 10.10.9.z"
echo "  PBS (SuperMicro): 10.10.9.w"
echo ""

echo "======================================"
echo "Installation Complete (Manual Steps)"
echo "======================================"
echo ""
echo "Next: Run C_Configure_Network.sh"
