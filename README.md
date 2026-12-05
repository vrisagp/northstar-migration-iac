# Northstar Cloud Services — Azure Migration and DR

## Project Summary

A hands-on Microsoft Azure cloud engineering project
demonstrating infrastructure automation, container
migration, disaster recovery, and financial governance.

This is the third project in the Northstar Cloud
Services cloud engineering portfolio.

## Technology Stack

- Microsoft Azure
- Azure Container Apps
- Azure Blob Storage
- Azure CLI
- Microsoft Entra ID
- Terraform
- GitHub Actions
- Docker
- Kubernetes
- GitHub Container Registry
- Azure Monitor
- Azure Cost Management

## Key Implementations

### Infrastructure as Code
- Terraform-managed Azure infrastructure
- Remote Azure Blob Storage state
- State locking
- Entra ID authentication
- GitHub Actions validation and planning

### Application Migration
- Containerized Northstar Operations Portal
- Versioned image in GitHub Container Registry
- Deployment to Azure Container Apps
- HTTPS health verification
- Consumption-based hosting and scale-to-zero

### Backup and Recovery
- Terraform state snapshots
- Private Azure recovery storage
- Independent container image archive
- Restore testing and application reconstruction

### Disaster Recovery
- Regional recovery deployment in North Central US
- Recovery verification using HTTP 200
- Terraform-based disaster recovery simulation
- Recovery-duration measurement
- Temporary infrastructure cleanup

### Cost Governance
- Subscription and resource-group budgets
- Actual and forecast spending alerts
- Azure Monitor email notifications
- Resource tagging audits
- Managed disk optimization and rollback testing

## Validation

The implementation exercises included:

- Terraform initialization and validation
- Terraform infrastructure planning
- GitHub Actions verification
- Application HTTPS health checks
- Backup and restore validation
- Secondary-region recovery validation
- Azure VM operating system verification
- Managed disk storage-tier rollback
- Temporary infrastructure cleanup

## Cost Optimization Findings

A 32 GiB Azure OS disk was successfully converted
from Standard SSD to Standard HDD, tested, and
reverted to its original tier.

The exercise demonstrated a reversible optimization.
No permanent storage-cost savings are claimed.

## Architecture

[View the architecture diagram](docs/architecture.md)

## Technical Reports

- [Migration Readiness](docs/migration-readiness.md)
- [Migration Execution](docs/migration-execution.md)
- [Backup and Recovery](docs/backup-and-recovery.md)
- [Restore Test](docs/restore-test-report.md)
- [Regional Disaster Recovery](docs/regional-disaster-recovery.md)
- [Cost Governance](docs/cost-governance.md)
- [Cost Optimization](docs/cost-optimization.md)

## Project Status

Implementation tasks 1–11: Completed

Task 12: Final portfolio validation in progress

## Disclaimer

This environment is an educational demonstration
using a fictional company. It is not a production
enterprise deployment.
```
