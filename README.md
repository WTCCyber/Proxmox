# ProxMox Hyperconvergence Lab - Script Documentation

## Overview

This directory contains automated scripts for constructing a complete ProxMox hyperconvergence environment with Ceph storage, high availability, and backup capabilities.

## Scripts Created

### Master Guide
- **ProxMox_Lab_Guide.sh** - Main entry point with overview of all sections

### Individual Section Scripts (A through O)

| Section | Script | Description |
|---------|--------|-------------|
| A | A_Configure_iDRAC_IPMI.sh | Configure out-of-band management on all servers |
| B | B_Install_ProxMox_PBS.sh | Installation guidance for ProxMox and PBS |
| C | C_Configure_Network.sh | Configure hostnames, IP addresses, /etc/hosts |
| D | D_Join_Cluster.sh | Create ProxMox cluster and join nodes |
| E | E_Install_Ceph.sh | Install Ceph on all nodes via Web UI |
| F | F_Configure_Monitors_Managers.sh | Configure Ceph Monitors and Managers |
| G | G_Create_OSDs.sh | Create Ceph Object Storage Daemons |
| H | H_Create_Storage_Pool.sh | Create RBD storage pool and verify |
| I | I_Deploy_VM.sh | Deploy test AlmaLinux VM with Kickstart |
| J | J_Enable_HA.sh | Enable High Availability on VM |
| K | K_Test_VM_Migration.sh | Test live VM migration between nodes |
| L | L_Configure_ProxMox_Backup.sh | Configure ProxMox Backup Server integration |
| M | M_Test_Server_Failure.sh | Simulate and recover from server failure |
| N | N_Restore_VM_from_Backup.sh | Test VM restore from PBS backup |
| O | O_Build_Documentation.sh | Create network documentation with draw.io |

## Architecture

### Infrastructure
- **3x Dell R630 Servers** - Running ProxMox v9.1.1
  - Node A (Cluster Master)
  - Node B (Cluster Member)
  - Node C (Cluster Member)
- **1x SuperMicro Server** - Running ProxMox Backup Server
  - ZFS RAID 1 storage (/dev/sda + /dev/sdb)

### Storage
- **Ceph Cluster**
  - 3 OSDs (one per ProxMox node on /dev/sdb)
  - 3 Monitors (distributed across nodes)
  - 2+ Managers (active/standby)
  - RBD Pool: "rbd" with size=3, PG autoscaling enabled

### Networking
- Management Network: vmbr0 (1Gb)
- Cluster Network: (configurable)
- Backup Network: (dedicated to PBS)
- Public Network: Internet access (DNS: 8.8.8.8)

### Services
- ProxMox Cluster: "classcluster"
- Higher Availability enabled on test VM
- ProxMox Backup Server with datastore
- Backup + Recovery system

## Directory Structure

```
Proxmox/
├── scripts/               # All executable scripts
│   ├── ProxMox_Lab_Guide.sh             # Master guide (run first)
│   ├── A_Configure_iDRAC_IPMI.sh
│   ├── B_Install_ProxMox_PBS.sh
│   ├── C_Configure_Network.sh
│   ├── D_Join_Cluster.sh
│   ├── E_Install_Ceph.sh
│   ├── F_Configure_Monitors_Managers.sh
│   ├── G_Create_OSDs.sh
│   ├── H_Create_Storage_Pool.sh
│   ├── I_Deploy_VM.sh
│   ├── J_Enable_HA.sh
│   ├── K_Test_VM_Migration.sh
│   ├── L_Configure_ProxMox_Backup.sh
│   ├── M_Test_Server_Failure.sh
│   ├── N_Restore_VM_from_Backup.sh
│   └── O_Build_Documentation.sh
├── README.md              # This file
└── proxmox project and evaluation criteria.txt  # Project requirements

```

## Getting Started

### Prerequisites

1. **Hardware Requirements:**
   - 3x Dell R630 servers with 2x SSDs each
   - 1x SuperMicro server with 2x SSDs
   - Network switch with gigabit ports
   - iDRAC/IPMI access to all servers

2. **Software Requirements:**
   - ProxMox 9.1.1 ISO (download link provided in docs)
   - ProxMox Backup Server installer
   - Custom AlmaLinux ISO with Kickstart (provided)
   - SSH client for script execution
   - Web browser for Web UI access
   - draw.io account or application

3. **Documentation Requirements:**
   - IP Address Management (IPAM) document
   - Physical server specifications
   - Network topology details

### Execution Steps

1. **Prepare Environment:**
   ```bash
   cd Proxmox/scripts
   chmod +x *.sh
   ```

2. **Update Configuration:**
   - Edit each script and update variables at the top:
     - NODE_A_IP, NODE_B_IP, NODE_C_IP
     - PBS_IP
     - Hostnames (if applicable)
     - Datastore names

3. **Run Master Guide (Optional):**
   ```bash
   ./ProxMox_Lab_Guide.sh
   ```

4. **Execute Sections in Order:**
   ```bash
   ./A_Configure_iDRAC_IPMI.sh
   ./B_Install_ProxMox_PBS.sh
   ./C_Configure_Network.sh
   ./D_Join_Cluster.sh
   # ... continue through section O
   ```

5. **Follow Printed Instructions:**
   - Each script provides detailed step-by-step guidance
   - Manual Web UI steps are clearly documented
   - Command outputs are shown for verification

## Script Features

### Automation
- **SSH-based execution** for remote commands
- **Connectivity testing** before attempting operations
- **Error handling** with fallback manual instructions
- **Progress verification** at each stage

### Manual Guidance
- **Web UI instructions** with navigation paths
- **Configuration templates** for copying/pasting
- **Command examples** for manual execution
- **Troubleshooting tips** for common issues

### Flexibility
- **Configurable settings** at script start
- **Support for both automated and manual steps**
- **Graceful degradation** if SSH unavailable
- **Clear status messages** (✓, ✗, ⚠)

## Configuration Variables

Each script contains a configuration section at the top. Update these before running:

```bash
# Example from C_Configure_Network.sh
NODE_A_IP="10.10.9.x"         # Update with actual IP
NODE_A_HOSTNAME="nsr#p#n#a.class.local"  # Update if different
CLUSTER_NAME="classcluster"    # Keep unless specified otherwise
```

## Estimated Timeline

| Phase | Sections | Duration |
|-------|----------|----------|
| Installation | A-B | 1-2 hours |
| Configuration | C-H | 1-2 hours |
| Deployment | I-K | 30-60 min |
| Backup/Recovery | L-N | 30-60 min |
| Documentation | O | 30 min |
| **TOTAL** | | **4-6 hours** |

## Troubleshooting

### SSH Connection Issues
- Verify SSH keys are configured or use password authentication
- Check firewall allows SSH (port 22) from your machine
- Verify network connectivity: `ping [node-ip]`

### Network Connectivity
- Ensure IPs in scripts match IPAM document
- Verify network interfaces are configured on target systems
- Check iDRAC/IPMI network is separate from management network

### Ceph Health Warnings
- HEALTH_WARN is normal until all OSDs are created
- HEALTH_OK expected after OSD creation and pool configuration
- Check with: `ceph -s` and `ceph osd tree`

### Web UI Unavailable
- Services may take 5-10 minutes to start after installation
- Check if ProxMox/PBS services have started: `systemctl status pveproxy`
- Try accessing via different browser or clear cache

### HA and Migration Issues
- Verify VM has HA enabled: `ha-manager status`
- Remove CD-ROM before enabling HA
- Check cluster communication: `pvecm status`

## Manual Web UI Steps

Some sections require Web UI access. Key URLs:

- **ProxMox Web UI:** https://[Node-A-IP]:8006
- **PBS Web UI:** https://[PBS-IP]:8007
- **iDRAC Console:** https://[iDRAC-IP]
- **IPMI Console:** https://[IPMI-IP]

## Security Considerations

- Default credentials used in lab environment only
- Change passwords in production after testing
- SSH keys recommended over password authentication
- Restrict iDRAC/IPMI access to management network
- Configure SSL certificates for Web UIs

## Support and Debugging

### Enable Debug Mode
Add to any script to see all commands:
```bash
set -x  # Show commands
set -v  # Show input lines
```

### Verify System State
```bash
# Check cluster
pvecm status

# Check Ceph
ceph -s
ceph osd tree

# Check VMs
qm list

# Check backups
ha-manager status
```

### Common Commands Reference
- Create cluster: `pvecm create [cluster-name]`
- Join cluster: `pvecm add [master-ip]`
- Check status: `pvecm status`
- HA enable: `ha-manager add vm:[vm-id]`
- Migrate VM: `qm migrate [vm-id] [target-node]`
- Ceph health: `ceph -s`

## Next Steps After Completion

1. **Monitor the environment:**
   - Watch Ceph health metrics
   - Verify backup schedules run
   - Test HA failover periodically

2. **Expand the lab:**
   - Deploy additional VMs
   - Configure more storage pools
   - Test disaster recovery scenarios

3. **Document lessons learned:**
   - Record performance baselines
   - Document any customizations
   - Note troubleshooting solutions

## Conclusion

These scripts provide a complete, guided implementation of a ProxMox hyperconvergence environment. Each section builds on previous work, resulting in a fully functioning high-availability infrastructure with backup and recovery capabilities.

For questions or issues, refer to the detailed instructions within each script or the official ProxMox and Ceph documentation.

---

**Last Updated:** April 8th, 2026
**ProxMox Version:** 9.1.1
**Lab Environment:** Classroom/Lab use
