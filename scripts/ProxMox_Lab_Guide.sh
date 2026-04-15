#!/bin/bash
# ProxMox Hyperconvergence Lab - Master Guide
# 
# This script provides an overview of all sections and guidance on running
# the individual scripts in the correct sequence
#
# USAGE: ./ProxMox_Lab_Guide.sh

clear

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║         ProxMox Hyperconvergence Lab - Master Guide           ║"
echo "║                                                               ║"
echo "║  Complete automated scripts for all project sections (A-O)   ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""

echo "PROJECT OVERVIEW"
echo "================"
echo ""
echo "This lab builds a hyperconverged ProxMox environment with:"
echo "  • 3x Dell R630 nodes running ProxMox"
echo "  • 1x SuperMicro backup server running PBS"
echo "  • Ceph storage cluster (3 OSDs)"
echo "  • RBD storage pool for VMs"
echo "  • High Availability VM"
echo "  • Backup and recovery system"
echo ""

echo "SCRIPT SECTIONS (A-O)"
echo "===================="
echo ""

# Define sections
declare -A sections
sections[A]="Configure iDRAC and IPMI"
sections[B]="Install ProxMox and ProxMox Backup Server (PBS)"
sections[C]="Configure IP, Hostnames, and /etc/hosts"
sections[D]="Join all Nodes to the Cluster"
sections[E]="Install Ceph"
sections[F]="Configure Monitors/Managers"
sections[G]="Create Ceph OSDs (Object Storage Daemons)"
sections[H]="Create Ceph Storage Pool"
sections[I]="Deploy VM"
sections[J]="Enable HA"
sections[K]="Test VM Migration"
sections[L]="Configure ProxMox Backup"
sections[M]="Test/Recover from Server Failure"
sections[N]="Test/Restore VM from ProxMox Backup"
sections[O]="Network/Build Documentation"

# Display sections
i=1
for section in A B C D E F G H I J K L M N O; do
    description="${sections[$section]}"
    printf "%2d. %s - %s\n" "$i" "$section" "$description"
    ((i++))
done

echo ""
echo "BEFORE RUNNING SCRIPTS"
echo "====================="
echo ""
echo "Required Setup:"
echo "  1. Verify all hardware is installed and accessible"
echo "  2. Obtain IP address information from IPAM document"
echo "  3. Have ProxMox 9.1.1 installer available (ISO download)"
echo "  4. Have PBS installer USB drive available"
echo "  5. Ensure network connectivity to all management interfaces"
echo ""

echo ""
echo "SCRIPT EXECUTION SEQUENCE"
echo "========================================"
echo ""

sections_list=(A B C D E F G H I J K L M N O)

for i in "${!sections_list[@]}"; do
    section="${sections_list[$i]}"
    description="${sections[${section}]}"
    script_file="${section}_*.sh"
    
    if [ $i -lt 5 ]; then
        complexity="Fast"
    elif [ $i -lt 10 ]; then
        complexity="Medium"
    else
        complexity="Long"
    fi
    
    if [ $i -eq 0 ]; then
        status="[FIRST]"
    elif [ $i -eq 14 ]; then
        status="[FINAL]"
    else
        status="[Next]"
    fi
    
    printf "%02d. Run: ./%s_*.sh\n" "$((i+1))" "$section"
    printf "    %s\n" "$description"
    printf "    Time: %s | Status: %s\n" "$complexity" "$status"
    echo ""
done

echo ""
echo "IMPORTANT NOTES"
echo "==============="
echo ""

echo "Configuration Files:"
echo "  • Update IPv4 addresses in each script BEFORE running"
echo "  • Scripts use variables at the top for easy customization"
echo "  • Example format: NODE_A_IP=\"10.10.9.x\""
echo ""

echo "SSH Key Setup:"
echo "  • Sections C-O require SSH access"
echo "  • Set up SSH keys or password auth before running"
echo "  • If SSH fails, follow manual steps provided in scripts"
echo ""

echo "Manual vs Automated:"
echo "  • Some sections (B, E, F, G, H, L, M, N, O) require Web UI"
echo "  • Scripts provide detailed step-by-step guidance"
echo "  • Other sections (D, J, K) have automated SSH commands"
echo ""

echo "Estimated Timeline:"
echo "  • Sections A-B: 1-2 hours (manual installation)"
echo "  • Sections C-H: 1-2 hours (configuration & setup)"
echo "  • Sections I-K: 30-60 minutes (VM deployment & testing)"
echo "  • Sections L-N: 30-60 minutes (backup setup & testing)"
echo "  • Section O: 30 minutes (documentation)"
echo "  • TOTAL: 4-6 hours for complete environment"
echo ""

echo ""
echo "QUICK START"
echo "==========="
echo ""
echo "1. Edit script variables:"
echo "   nano A_Configure_iDRAC_IPMI.sh"
echo ""
echo "2. Make executable:"
echo "   chmod +x A_Configure_iDRAC_IPMI.sh"
echo ""
echo "3. Run first section:"
echo "   ./A_Configure_iDRAC_IPMI.sh"
echo ""
echo "4. Follow printed instructions"
echo ""
echo "5. Move to next section when current one completes"
echo ""

echo ""
echo "HELPFUL COMMANDS"
echo "================"
echo ""

cat << 'EOF'
SSH into a node:
  ssh root@10.10.9.x

Check ProxMox status:
  pvecm status
  pvecm nodes

Check Ceph status:
  ceph -s
  ceph osd tree
  ceph health

List VMs:
  qm list

Access ProxMox Web UI:
  https://10.10.9.x:8006

Access PBS Web UI:
  https://10.10.9.w:8007

Enable debugging in scripts (show SSH commands):
  set -x
  
EOF

echo ""
echo "TROUBLESHOOTING"
echo "==============="
echo ""

echo "Common Issues:"
echo ""
echo "  • SSH Authentication Failed"
echo "    Solution: Configure SSH keys or use password auth"
echo ""
echo "  • Network Unreachable"
echo "    Solution: Verify IPs match IPAM, ping to test connectivity"
echo ""
echo "  • Ceph Health WARN"
echo "    Solution: Normal during setup, resolves after OSD creation"
echo ""
echo "  • Web UI Unreachable"
echo "    Solution: Wait for services to start (2-5 minutes)"
echo ""

echo ""
echo "======================================"
echo "Ready to begin ProxMox Lab!"
echo "======================================"
echo ""

read -p "Continue with setup? (y/n) " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo ""
    echo "Starting with Section A..."
    echo ""
    
    if [ -f "A_Configure_iDRAC_IPMI.sh" ]; then
        read -p "Run Section A now? (y/n) " -n 1 -r
        echo ""
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            bash ./A_Configure_iDRAC_IPMI.sh
        fi
    else
        echo "Scripts not found in current directory."
        echo "Make sure you're in the ProxMox lab directory."
    fi
else
    echo "Setup cancelled. Run this script again when ready."
fi
