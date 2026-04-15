#!/bin/bash
# Section C: Configure IP, Hostnames, and /etc/hosts
# This script configures hostnames and /etc/hosts on all nodes
#
# USAGE: ./C_Configure_Network.sh
# 
# Before running, update the CONFIGURATION SECTION below with your actual IPs and hostnames

echo "======================================"
echo "Section C: Configure IP & Hostnames"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
# Update these with your actual values from IPAM
NODE_A_IP="10.10.9.27"
NODE_A_HOSTNAME="nsr4p1n1a.class.local"
NODE_A_HOSTNAME_SHORT="nsr4p1n1a"

NODE_B_IP="10.10.9.29"
NODE_B_HOSTNAME="nsr4p1n1b.class.local"
NODE_B_HOSTNAME_SHORT="nsr4p1n1b"

NODE_C_IP="10.10.9.31"
NODE_C_HOSTNAME="nsr4p1n1c.class.local"
NODE_C_HOSTNAME_SHORT="nsr4p1n1c"

PBS_IP="10.10.9.w"
PBS_HOSTNAME="nsr4p1n1d.class.local"
PBS_HOSTNAME_SHORT="nsr4p1n1d"

ROOT_USER="root"
# ==========================================

# Function to configure a node
configure_node() {
    local node_ip=$1
    local hostname=$2
    local hostname_short=$3
    local node_name=$4
    
    echo "Configuring $node_name at $node_ip..."
    echo ""
    
    # Test connectivity
    if ! ping -c 1 "$node_ip" &> /dev/null; then
        echo "✗ Cannot reach $node_ip. Skipping..."
        echo ""
        return 1
    fi
    
    echo "✓ Connected to $node_ip"
    echo ""
    
    # Note: Assuming SSH key-based auth is already set up
    # If not, you'll need to enter passwords or configure SSH keys first
    
    echo "  Setting hostname to: $hostname"
    ssh "$ROOT_USER@$node_ip" "hostnamectl set-hostname $hostname_short" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "  ✓ Hostname set"
    else
        echo "  ⚠ Could not set hostname remotely (SSH key not configured?)"
    fi
    
    echo ""
    
    # Display /etc/hosts template for manual entry
    cat << EOF
  Update /etc/hosts on $node_name with the following entries:
  
  127.0.0.1              localhost
  $NODE_A_IP    $NODE_A_HOSTNAME    $NODE_A_HOSTNAME_SHORT
  $NODE_B_IP    $NODE_B_HOSTNAME    $NODE_B_HOSTNAME_SHORT
  $NODE_C_IP    $NODE_C_HOSTNAME    $NODE_C_HOSTNAME_SHORT
  $PBS_IP       $PBS_HOSTNAME       $PBS_HOSTNAME_SHORT

EOF

    # Configure DNS in /etc/resolv.conf
    echo "  Configuring DNS resolver..."
    echo "  Command to run on $node_name:"
    echo "    echo 'nameserver 8.8.8.8' >> /etc/resolv.conf"
    echo ""
}

# ========== MAIN CONFIGURATION ==========

echo "CONFIGURATION DETAILS:"
echo "====================="
echo "Node A: $NODE_A_IP  - $NODE_A_HOSTNAME"
echo "Node B: $NODE_B_IP  - $NODE_B_HOSTNAME"
echo "Node C: $NODE_C_IP  - $NODE_C_HOSTNAME"
echo "PBS:    $PBS_IP     - $PBS_HOSTNAME"
echo ""

read -p "Continue with configuration? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

echo ""
echo "Starting configuration..."
echo ""

# Configure each node
configure_node "$NODE_A_IP" "$NODE_A_HOSTNAME" "$NODE_A_HOSTNAME_SHORT" "Node A (Datacenter)"
configure_node "$NODE_B_IP" "$NODE_B_HOSTNAME" "$NODE_B_HOSTNAME_SHORT" "Node B"
configure_node "$NODE_C_IP" "$NODE_C_HOSTNAME" "$NODE_C_HOSTNAME_SHORT" "Node C"
configure_node "$PBS_IP" "$PBS_HOSTNAME" "$PBS_HOSTNAME_SHORT" "PBS (Backup Server)"

echo ""
echo "======================================"
echo "IMPORTANT - MANUAL STEPS REQUIRED"
echo "======================================"
echo ""
echo "SSH key-based authentication may not be configured yet."
echo "Perform these steps manually on each node:"
echo ""
echo "1. SSH into each node:"
echo "   ssh root@[node-ip]"
echo ""
echo "2. Set hostname (if not already done):"
echo "   hostnamectl set-hostname [hostname-short]"
echo ""
echo "3. Edit /etc/hosts and add all entries above"
echo "   nano /etc/hosts"
echo ""
echo "4. Add DNS resolver:"
echo "   echo 'nameserver 8.8.8.8' >> /etc/resolv.conf"
echo ""
echo "5. Verify configuration:"
echo "   hostname"
echo "   cat /etc/hosts"
echo "   ping -c 1 [other-node-hostname]"
echo ""

echo "======================================"
echo "Configuration template provided"
echo "======================================"
echo ""
echo "Next: Run D_Join_Cluster.sh"
