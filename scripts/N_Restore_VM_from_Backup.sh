#!/bin/bash
# Section N: Test/Restore VM from ProxMox Backup
# This script provides guidance for testing VM restore from PBS backup

echo "======================================"
echo "Section N: Restore VM from Backup"
echo "======================================"
echo ""

# ========== CONFIGURATION SECTION ==========
NODE_A_IP="10.10.9.x"
PBS_IP="10.10.9.w"
VM_ID="9001"
VM_NAME="AlmaLinux-Test"
BACKUP_DATASTORE="pbs-backup"  # Adjust to match your PBS storage ID
# ==========================================

echo "Backup Restore Test"
echo "=================="
echo ""
echo "This test verifies backup integrity by:"
echo "  1. Removing (destroying) the original VM"
echo "  2. Restoring it from PBS backup"
echo "  3. Verifying VM functionality"
echo ""

read -p "Continue with backup restore test? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

echo ""
echo "=========================================="
echo "Step 1: STOP AND DESTROY ORIGINAL VM"
echo "=========================================="
echo ""

echo "1. Open ProxMox Web UI: https://$NODE_A_IP:8006"
echo ""
echo "2. Navigate to VM: $VM_ID ($VM_NAME)"
echo ""
echo "3. Stop the VM if running:"
echo "   - Click 'Shutdown' or 'Stop'"
echo "   - Wait for VM to stop"
echo ""
echo "4. Destroy the VM:"
echo "   - Right-click on VM in left pane"
echo "   - Select 'Remove' or 'Delete'"
echo "   - Confirm: 'Destroy' (or disable preserving data)"
echo ""
echo "5. Verify VM is deleted:"
echo "   - VM should no longer appear in VM list"
echo ""

read -p "Press Enter after deleting original VM: " -r

echo ""
echo "=========================================="
echo "Step 2: RESTORE VM FROM PBS BACKUP"
echo "=========================================="
echo ""

echo "1. In ProxMox Web UI, navigate to:"
echo "   Datacenter --> Backup --> Proxmox Backup Server"
echo ""
echo "2. Look for backed up VM in the list"
echo "   (From PBS datastore $BACKUP_DATASTORE)"
echo ""
echo "3. Click on the backup snapshot to expand options"
echo ""
echo "4. Click 'Restore' button"
echo ""
echo "5. In the Restore dialog:"
echo "   - Restore to: (select target node, e.g., Node A)"
echo "   - VM ID: (keep original $VM_ID or choose new ID)"
echo "   - Verify all settings match"
echo ""
echo "6. Click 'Restore' to start restore process"
echo ""
echo "7. Monitor restore progress:"
echo "   - Datacenter --> Tasks (shows current progress)"
echo "   - May take 5-15 minutes depending on backup size"
echo ""

read -p "Press Enter after restoration completes: " -r

echo ""
echo "=========================================="
echo "Step 3: VERIFY RESTORED VM"
echo "=========================================="
echo ""

echo "1. Check VM exists in ProxMox:"
echo "   - Should see VM $VM_ID in VM list"
echo "   - Status should be 'stopped'"
echo ""
echo "2. Start the restored VM:"
echo "   - Select VM $VM_ID"
echo "   - Click 'Start' button"
echo "   - Wait for VM to boot and reach running state"
echo ""
echo "3. Verify VM functionality:"
echo "   - Open VM Console to verify boot completes"
echo "   - Log in with default credentials"
echo "   - Check system is operational"
echo ""

echo ""
echo "Step 4: Verify Data Integrity"
echo "---------------------------"
echo ""

echo "SSH into restored VM and verify:"
echo ""
echo "  ssh student@[restored-vm-ip]"
echo "  whoami              # Should show: student"
echo "  date               # Should show current date/time"
echo "  df -h              # Should show disk usage"
echo "  sudo su -          # Can escalate to root"
echo ""

echo ""
echo "Step 5: Check System Configuration"
echo "-------------------------------"
echo ""

echo "Verify system was restored with all configuration:"
echo ""
echo "  - Network configuration intact"
echo "  - System hostname correct"
echo "  - Files and data preserved"
echo "  - Services running as expected"
echo ""

echo ""
echo "======================================"
echo "Backup Restore Test Complete"
echo "======================================"
echo ""
echo "Expected Results:"
echo "  ✓ Original VM successfully deleted"
echo "  ✓ VM successfully restored from backup"
echo "  ✓ Restored VM boots and is functional"
echo "  ✓ Data and configuration preserved"
echo ""
echo "Backup reliability verified!"
echo ""

echo "Next: Run O_Build_Documentation.sh"
