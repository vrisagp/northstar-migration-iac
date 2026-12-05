
# Northstar Cloud Services — Cloud Architecture

## Overview

Northstar Cloud Services is a fictional enterprise
environment developed to demonstrate practical
Microsoft Azure infrastructure, operations,
migration, disaster recovery, and cost management.

## Production Migration Architecture

```mermaid
flowchart TB
    User["Application User"]

    subgraph Source["Development and Source Control"]
        Docker["Local Docker and Kubernetes"]
        GHCR["GitHub Container Registry"]
        Repo["GitHub Terraform Repository"]
        CI["GitHub Actions - Validate and Plan"]
    end

    subgraph Azure["Azure - Canada Central"]
        CAE["Container Apps Environment"]
        App["Northstar Operations Portal"]
        Storage["Azure Blob Storage"]
        Budgets["Azure Cost Management Budgets"]
        Alerts["Azure Monitor Email Action Group"]
    end

    Entra["Microsoft Entra ID - OIDC"]

    Docker --> GHCR
    GHCR -->|"Versioned container image"| App
    User -->|"HTTPS"| App
    App --> CAE

    Repo --> CI
    CI -->|"Federated authentication"| Entra
    Entra -->|"Authorized Terraform plan"| Azure

    Repo -->|"Manual Terraform apply"| CAE
    Storage -->|"Terraform remote state"| CI
    Storage -->|"State and recovery artifacts"| CAE

    Budgets -.->|"Cost monitoring"| Azure
    Budgets --> Alerts
```

The architecture uses manual Terraform deployment.
GitHub Actions performs validation and planning,
not automatic production deployment.

## Infrastructure Components

| Component | Implementation |
|---|---|
| Primary region | Canada Central |
| Application hosting | Azure Container Apps Express |
| Container runtime | Nginx container |
| Container registry | GitHub Container Registry |
| Infrastructure as Code | Terraform |
| State backend | Azure Blob Storage |
| CI validation | GitHub Actions |
| Authentication | Microsoft Entra ID with OIDC |
| Application ingress | HTTPS |
| Scaling | 0 to 1 replica |
| Financial governance | Azure Budgets and Action Groups |

## Backup and Recovery

Protected recovery artifacts include:

- Terraform remote state snapshot
- Terraform configuration archive
- Application configuration metadata
- Versioned container image archive

The recovery artifacts are stored in private Azure
Blob Storage containers.

## Disaster Recovery

Primary region: Canada Central

Tested recovery region: North Central US

Recovery strategy: Manual application reconstruction
using Terraform and a versioned container image.

The secondary-region application was successfully
deployed, tested, and destroyed after the recovery
exercise.

The DR deployment is not permanently active.

## Security Considerations

- Remote Terraform state is stored in Azure Blob Storage
- Microsoft Entra ID authentication is used for access
- GitHub Actions uses OIDC federated credentials
- Application ingress uses HTTPS
- Recovery containers have private Blob access
- Infrastructure changes are reviewed through
  Terraform plans

## Current Limitations

- Application ingress is publicly accessible
- Automatic regional failover is not configured
- Terraform state and recovery storage use LRS
- No persistent application database is deployed
- A production RTO or RPO has not been formally established

## Related Documentation

- [Migration Execution](migration-execution.md)
- [Backup and Recovery](backup-and-recovery.md)
- [Restore Test](restore-test-report.md)
- [Regional Disaster Recovery](regional-disaster-recovery.md)
- [Cost Governance](cost-governance.md)
- [Cost Optimization](cost-optimization.md)
```
