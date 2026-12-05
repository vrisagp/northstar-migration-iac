# Northstar Cloud Services — Azure Cost Optimization Report

## 1. Project Overview

**Project:** Cloud Migration, Disaster Recovery and Cost Optimization  
**Task:** 11 — Azure Cost Optimization and Savings Analysis  
**Cloud Platform:** Microsoft Azure  
**Subscription:** Azure for Students  
**Region:** Canada Central  
**Implementation Date:** December 5, 2026  
**Status:** Optimization Experiment Completed Successfully

## 2. Objective

Evaluate opportunities to reduce Microsoft Azure infrastructure costs while maintaining system availability, security, and recoverability.

The exercise focused on:

- Identifying resources responsible for Azure spending
- Reviewing virtual machine utilization
- Investigating managed disk storage costs
- Testing a lower-cost storage tier
- Validating operating system functionality
- Practicing backup and rollback procedures
- Evaluating potential savings
- Preserving the original infrastructure

## 3. Initial Azure Cost Baseline

Azure Cost Management was used to review subscription spending.

| Metric | Initial Value |
|---|---|
| Review date | December 5, 2026 |
| Month-to-date actual cost | CA$0.57 |
| Forecasted monthly cost | CA$3.82 |
| Primary reported cost category | Storage |
| Primary reported resource type | Managed disk |
| Primary resource group | `rg-northstar-dev-cac-001` |

These amounts represent a point-in-time Azure Cost Management snapshot. They are not final monthly charges.

### Cost Optimization Opportunity

The original Northstar development environment contained a deallocated virtual machine with an attached managed OS disk.

Although virtual machine compute charges stop when the VM is deallocated, provisioned managed disks can continue generating storage costs.

The OS disk was therefore selected for a controlled storage-tier optimization experiment.

## 4. Resource Inventory

### Virtual Machine

| Property | Value |
|---|---|
| VM name | `vm-northstar-app-01` |
| Resource group | `rg-northstar-dev-cac-001` |
| VM size | `Standard_B2pls_v2` |
| Operating system | Ubuntu 22.04 LTS |
| Architecture | ARM64 |
| Initial power state | VM deallocated |
| Final power state | VM deallocated |

### Managed OS Disk

| Property | Value |
|---|---|
| Disk name | `vm-northstar-app-01_OsDisk_1_ef4c79b33b8741c6b012c302b67056b5` |
| Provisioned size | 32 GiB |
| Original storage SKU | `StandardSSD_LRS` |
| Tested storage SKU | `Standard_LRS` |
| Final storage SKU | `StandardSSD_LRS` |
| Disk state | Reserved |
| Attached VM | `vm-northstar-app-01` |

The disk was attached to the VM and was not an orphaned resource.

## 5. Optimization Strategy

The exercise evaluated converting the OS disk from Standard SSD to Standard HDD.

### Storage Tier Comparison

| Feature | Standard SSD | Standard HDD |
|---|---|---|
| Azure SKU | `StandardSSD_LRS` | `Standard_LRS` |
| Disk capacity | 32 GiB | 32 GiB |
| Relative storage price | Higher | Generally lower |
| Performance | Better latency and responsiveness | Lower performance |
| Suitable workload | Frequently accessed development environments | Infrequently accessed workloads |

The expected benefit was reduced base disk storage cost.

The primary trade-off was reduced disk performance if the virtual machine needed to be used regularly.

## 6. Implementation Procedure

### Phase 1 — Verify VM State

Used Azure CLI to confirm that the virtual machine was deallocated before modifying its disk.

```bash
az vm list \
  --resource-group rg-northstar-dev-cac-001 \
  --show-details \
  --query "[].{Name:name,PowerState:powerState}" \
  -o table
```

**Result:** PASS — VM deallocated.

### Phase 2 — Create Recovery Snapshot

Created an incremental Standard LRS snapshot of the existing OS disk.

**Snapshot name:** `snap-northstar-os-before-hdd`

```bash
az snapshot create \
  --resource-group "$RG" \
  --name "snap-northstar-os-before-hdd" \
  --source "$DISK_ID" \
  --sku Standard_LRS \
  --incremental true
```

Verified the snapshot provisioning state.

**Result:** PASS — `Succeeded`.

The temporary snapshot provided a recovery point before changing the disk storage tier.

### Phase 3 — Convert Standard SSD to Standard HDD

Executed:

```bash
az disk update \
  --ids "$DISK_ID" \
  --sku Standard_LRS
```

Verified the disk configuration.

| Property | Result |
|---|---|
| Provisioning state | Succeeded |
| Disk size | 32 GiB |
| New SKU | `Standard_LRS` |
| Attachment state | Reserved |

**Result:** PASS — Disk converted successfully to Standard HDD.

### Phase 4 — Validate Virtual Machine Health

Started the virtual machine after the disk conversion.

```bash
az vm start \
  --resource-group "$RG" \
  --name "$VM"
```

Executed a remote operating system verification:

```bash
az vm run-command invoke \
  --resource-group "$RG" \
  --name "$VM" \
  --command-id RunShellScript \
  --scripts "uname -a; df -h /"
```

### Operating System Verification

The command successfully returned Ubuntu Linux system information and filesystem capacity.

| Metric | Observed Result |
|---|---|
| Operating system | Ubuntu Linux |
| Architecture | aarch64 |
| Root filesystem | `/dev/root` |
| Filesystem capacity | 31 GiB |
| Used space | 1.9 GiB |
| Available space | 29 GiB |
| Utilization | 7% |
| Command execution | Successful |

**Result:** PASS — The virtual machine successfully started and responded to Azure Run Command after conversion to Standard HDD.

### Phase 5 — Stop Compute Charges

Deallocated the virtual machine after testing.

```bash
az vm deallocate \
  --resource-group "$RG" \
  --name "$VM"
```

Verified:

`VM deallocated`

**Result:** PASS.

## 7. Rollback and Cleanup

After successfully validating the HDD configuration, the exercise included a rollback to the original storage tier.

### Snapshot Cleanup

Deleted the temporary recovery snapshot:

```bash
az snapshot delete \
  --resource-group "$RG" \
  --name "snap-northstar-os-before-hdd"
```

This removed the temporary snapshot resource and avoided retaining unnecessary snapshot storage.

### Disk Rollback

Reverted the OS disk to Standard SSD:

```bash
az disk update \
  --ids "$DISK_ID" \
  --sku StandardSSD_LRS
```

Azure returned a successful update with:

`sku.name = StandardSSD_LRS`

**Result:** PASS — Original storage tier restored.

### Final Infrastructure State

| Resource | Final State |
|---|---|
| Virtual machine | Deallocated |
| OS disk size | 32 GiB |
| OS disk SKU | Standard SSD |
| OS disk attachment | Preserved |
| Temporary snapshot | Deleted |
| Original VM configuration | Preserved |

The final storage tier matches the original configuration.

## 8. Cost Optimization Analysis

### Optimization Opportunity

The disk-tier conversion demonstrated that the Northstar OS disk can operate on Standard HDD storage.

Standard HDD generally has a lower base storage price than Standard SSD, although transaction costs and workload requirements may affect overall savings.

### Savings Classification

| Measurement | Outcome |
|---|---|
| Lower-cost disk tier tested | Yes |
| VM functional verification | Passed |
| Original disk tier restored | Yes |
| Permanent disk-tier reduction | No |
| Verified ongoing monthly savings | Not established |
| Realized ongoing savings from this disk change | None, because the change was reversed |

The exercise validated the feasibility of a lower-cost storage configuration but did not retain that configuration.

Any future savings estimate must use applicable Azure rates, actual utilization and billing data.

### Compute Cost Control

The VM was already deallocated before the exercise and was returned to the deallocated state afterward.

This avoids ongoing VM compute charges during periods when the lab VM is unused.

The temporary VM startup and snapshot may have incurred small charges during testing.

## 9. Additional Northstar Cost Controls

The wider Northstar Cloud Services environment also uses:

- Azure Container Apps Consumption hosting
- Minimum container replicas set to zero
- Maximum container replicas limited to one
- Terraform-managed infrastructure
- Reusable versioned container images
- Removal of temporary disaster recovery resources
- Azure subscription-level budget alerts
- Migration resource-group budget alerts
- Azure Monitor email notifications
- Resource tagging conventions
- Resource-level cost analysis
- VM deallocation when not in use

These practices help limit unnecessary cloud resource consumption.

## 10. Verification Results

| Verification | Status |
|---|---|
| Initial Azure cost baseline reviewed | PASS |
| VM power state checked | PASS |
| Managed disk SKU identified | PASS |
| Managed disk size identified | PASS |
| Recovery snapshot created | PASS |
| Snapshot provisioning verified | PASS |
| Standard SSD converted to Standard HDD | PASS |
| HDD disk configuration verified | PASS |
| Ubuntu VM started successfully | PASS |
| Remote operating system command executed | PASS |
| Root filesystem health checked | PASS |
| VM deallocated after testing | PASS |
| Temporary snapshot deleted | PASS |
| Disk reverted to Standard SSD | PASS |
| Permanent cost reduction measured | Not applicable — optimization reverted |

## 11. Lessons Learned

1. Azure virtual machines can continue generating storage charges after compute has been deallocated.
2. Managed disk pricing and compute pricing must be reviewed separately.
3. Storage-tier optimization must consider workload performance requirements.
4. Recovery snapshots provide protection during infrastructure changes.
5. Azure CLI can be used to implement, validate, and reverse infrastructure optimization.
6. Temporary validation resources should be cleaned up to avoid unnecessary charges.
7. Estimated cost reductions must be distinguished from actual realized savings.
8. Cost optimization is successful when it improves efficiency without compromising infrastructure reliability.

## 12. Conclusion

Northstar Cloud Services successfully completed a controlled Azure managed-disk cost optimization experiment.

The exercise included creating a recovery snapshot, converting a 32 GiB OS disk from Standard SSD to Standard HDD, starting and validating the Ubuntu virtual machine, and deallocating the VM to prevent ongoing compute usage.

The original Standard SSD tier was then restored successfully, and the temporary snapshot was deleted.

The experiment demonstrated technical feasibility, change validation, rollback capability, and cost-aware infrastructure management.

Because the lower-cost tier was not retained, no permanent storage-cost savings are claimed.
