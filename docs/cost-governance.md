
# Northstar Cloud Services — Azure Cost Governance Report

## 1. Project Overview

**Project:** Cloud Migration, Disaster Recovery and Cost Optimization  
**Task:** 10 — Azure Cost Management and Governance  
**Cloud Platform:** Microsoft Azure  
**Subscription:** Azure for Students  
**Review Date:** December 5, 2026  
**Implementation Status:** Completed

## 2. Objective

Implement Azure cost monitoring, spending budgets,
email notifications, and resource tagging governance
for the Northstar Cloud Services environment.

## 3. Azure Cost Baseline

The initial December 2026 cost analysis showed:

| Metric | Value |
|---|---|
| Month-to-date actual cost | CA$0.57 |
| Forecasted monthly cost | CA$3.82 |
| Primary cost category | Storage |
| Primary billed resource | Managed disk |
| Resource group | rg-northstar-dev-cac-001 |
| Billing currency | CAD |

The original Northstar development managed disk was
identified as a potential cost optimization candidate.

**Note:** These values represent the December 5, 2026
cost analysis snapshot. Azure billing data may be delayed.

## 4. Azure Budget Configuration

### Subscription-Wide Budget

| Setting | Configuration |
|---|---|
| Budget Name | budget-northstar-monthly |
| Scope | Azure for Students subscription |
| Budget Amount | CA$10.00 |
| Reset Period | Monthly |
| Actual Cost Alert 1 | 50% — CA$5.00 |
| Actual Cost Alert 2 | 80% — CA$8.00 |
| Actual Cost Alert 3 | 100% — CA$10.00 |
| Forecast Alert | 100% |
| Notification | Email |

The subscription budget monitors spending across
the entire Azure environment.

### Migration Resource Group Budget

| Setting | Configuration |
|---|---|
| Budget Name | budget-northstar-migration-monthly |
| Resource Group | rg-northstar-migration-cac-001 |
| Budget Amount | CA$5.00 |
| Reset Period | Monthly |
| Actual Cost Alert 1 | 50% — CA$2.50 |
| Actual Cost Alert 2 | 80% — CA$4.00 |
| Actual Cost Alert 3 | 100% — CA$5.00 |

This budget isolates the migrated application's
spending from other workloads.

## 5. Azure Monitor Notifications

An Azure Monitor Action Group was configured for
cost-related notifications.

**Action Group:** ag-northstar-cost-cac-001  
**Display Name:** NSCost  
**Notification Method:** Email

### Verification Results

| Test | Result |
|---|---|
| Action Group creation | PASS |
| Email notification configuration | PASS |
| Test notification received | PASS |
| Migration budget association | PASS |

The Action Group provides a reusable notification
destination for Azure operational alerts.

## 6. Resource Tag Governance

Northstar resources were audited using Azure CLI.

### Standard Tagging Convention

| Tag | Expected Value |
|---|---|
| Project | NorthstarCloud |
| Environment | Development |
| Owner | CloudLab |
| Workload | Migration |

### Audited Resource Groups

- rg-northstar-migration-cac-001
- rg-northstar-tfstate-cac-001

### Audit Execution

- Migration resource inventory: Completed
- Terraform state storage inventory: Completed
- Resource group tags inspected: Completed
- Missing or inconsistent tags: Completed

Terraform-managed resource tags should be corrected
through Terraform to prevent configuration drift.

## 7. Cost Governance Strategy

The Northstar environment follows these controls:

1. Subscription-wide monthly budget monitoring
2. Workload-specific monthly spending alerts
3. Actual and forecasted cost notifications
4. Azure Monitor email notification testing
5. Consistent project and environment tags
6. Resource group cost attribution
7. Consumption-based container hosting
8. Container Apps scale-to-zero
9. Removal of temporary disaster recovery resources
10. Regular Azure Cost Analysis reviews

## 8. Limitations

Azure budgets provide financial visibility and
notifications but do not enforce hard spending limits.

Cost Management data and budget alerts may be delayed.

The measured cost baseline is not a complete estimate
of future monthly Azure usage.

## 9. Verification Summary

| Implementation Check | Status |
|---|---|
| Azure cost baseline reviewed | PASS |
| Subscription budget verified | PASS |
| Forecast alert configuration updated | PASS |
| Migration budget created | PASS |
| Action Group configured | PASS |
| Email notification tested | PASS |
| Resource tag audit executed | PASS |

## 10. Conclusion

Northstar Cloud Services implemented Azure cost
governance through subscription-level and workload-level
budgets, proactive notifications, resource tagging,
and cost reporting.

The initial cost analysis identified managed disk
storage as a potential optimization opportunity.

The environment now has monitoring and alerting
controls to support responsible Azure spending.

