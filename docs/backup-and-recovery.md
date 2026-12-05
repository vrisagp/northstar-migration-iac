
# Northstar Cloud Services — Backup and Recovery

## Backup Scope
- Terraform remote state snapshot
- Committed Terraform configuration
- Azure Container App configuration summary
- Versioned container image archive

## Backup Location
Storage account: stns56d5dfbc90d647a8
Container: northstar-recovery
Region: Canada Central
Replication: LRS
Access: Private, Microsoft Entra RBAC

## Protection
- Blob soft delete: 7 days
- Container soft delete: 7 days
- Terraform state: manual point-in-time snapshot

## Recovery Sources
- GitHub Terraform repository
- Azure Blob recovery artifacts
- Original GitHub Container Registry image
- Archived Docker image

## Verification
- Blob uploads: [PASS]
- Terraform state snapshot: [PASS]
- Container image archive: [PASS]
- SHA-256 checksum: [HASH RECORDED]

## Limitations
- Manual backups; no automatic schedule
- Regional outage can affect LRS backups
- No persistent application database exists
- Restore time has not yet been measured

## Next
Task 8: Perform a controlled recovery test.
Task 9: Define regional DR and measure RTO/RPO.
```
