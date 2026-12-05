# Northstar Cloud Services — Regional Disaster Recovery Report

## 1. Objective

Validate that the Northstar Operations Portal can be successfully reconstructed in a secondary Azure region using Terraform, while ensuring that the primary application remains operational.

**Project:** Cloud Migration, Disaster Recovery and Cost Optimization  
**Task:** 9 — Regional Disaster Recovery  
**Test Date:** December 5, 2026  
**Final Status:** PASS — Recovery drill completed successfully

## 2. Disaster Recovery Architecture

| Component | Configuration |
|---|---|
| Primary Region | Canada Central |
| Disaster Recovery Region | North Central US |
| Cloud Provider | Microsoft Azure |
| Hosting Service | Azure Container Apps Express |
| Infrastructure as Code | Terraform |
| Container Registry | GitHub Container Registry (GHCR) |
| Recovery Strategy | Manual regional reconstruction |
| CPU | 0.25 vCPU |
| Memory | 0.5 GiB |
| Minimum Replicas | 0 |
| Maximum Replicas | 1 |
| HTTPS Ingress | Enabled |

### Container Image

`ghcr.io/vrisagp/northstar-web:sha-e54655d3031f8da95d038c050e23a29dabac13af`

## 3. Challenges and Troubleshooting

### Challenge 1 — Canada East Deployment Restriction

The initial DR deployment targeted Canada East but failed with:

`403 Forbidden — RequestDisallowedByAzure`

**Root Cause:** The Azure for Students subscription had an Azure Policy restricting deployments to specific regions.

**Resolution:**

1. Investigated the Azure deployment error.
2. Retrieved the assigned Azure Policy using Azure CLI.
3. Identified the permitted deployment regions:
   - Denmark East
   - North Central US
   - Belgium Central
   - Canada Central
   - Sweden Central
4. Selected North Central US as the secondary recovery region.
5. Deleted the partially created Canada East resource group.

### Challenge 2 — Regional Resource Quota Verification

Before deploying to North Central US, verified the following quotas:

| Quota | Usage | Limit |
|---|---:|---:|
| Managed Environment Count | 0 | 1 |
| Express Environment Count | 0 | 350 |
| Sandbox Cores | 0 | 10 |

**Resolution:** Confirmed sufficient available quota before proceeding with Terraform.

## 4. Disaster Recovery Execution

The regional recovery drill followed these steps:

1. Updated Terraform to target North Central US.
2. Created a temporary disaster recovery resource group.
3. Provisioned an Azure Container Apps environment.
4. Deployed the existing versioned Northstar container image.
5. Enabled public HTTPS ingress.
6. Verified that the recovered application loaded successfully.
7. Confirmed the primary Canada Central application remained healthy.
8. Destroyed the temporary DR resources after testing.
9. Verified that the temporary resource group was deleted.

The original production application was not interrupted during the exercise.

## 5. Test Results

| Verification Test | Result |
|---|---|
| Azure Policy region verification | PASS |
| North Central US quota verification | PASS |
| Terraform configuration validation | PASS |
| Terraform deployment | PASS |
| DR Container App provisioning | PASS |
| DR application HTTPS connectivity | PASS |
| DR application HTTP 200 response | PASS |
| Northstar portal visual verification | PASS |
| Primary Canada Central HTTP 200 response | PASS |
| Recovery duration measurement | PASS |
| Temporary DR resource cleanup | PASS |
| Primary application remained operational | PASS |

**Overall Test Result: PASS**

## 6. Recovery Metrics

| Metric | Recorded Result |
|---|---|
| Test Date | December 5, 2026 |
| Recovery Region | North Central US |
| Recovery Method | Terraform-based reconstruction |
| Deployment Recovery Time | [Enter measured seconds] |
| DR Application HTTP Response | 200 OK |
| Primary Application HTTP Response | 200 OK |
| Application Data Loss | None observed in this stateless application drill |
| Temporary DR Infrastructure | Successfully removed |
| Terraform Configuration Version | [Enter Git commit hash] |

The exact temporary DR URL is not retained in this report because the recovery environment was destroyed after testing.

## 7. RTO and RPO Analysis

### Recovery Time Objective (RTO)

The drill measured the elapsed time between initiating the Terraform deployment and receiving a successful HTTP 200 response from the recovered application.

**Measured reconstruction duration:** [Enter measured seconds]

This is a recovery drill measurement, not an established production RTO. A complete production RTO would also account for incident detection, escalation, authorization and traffic redirection.

### Recovery Point Objective (RPO)

The Northstar Operations Portal is currently a stateless containerized application without a persistent business database.

Recovery depends on:

- The latest available Terraform configuration
- A known-good container image
- Available application configuration
- Protected infrastructure state and backups

No persistent business data loss was observed during the drill.

A production RPO has not been formally established.

## 8. Cost Optimization

The disaster recovery exercise used:

- Azure Container Apps Express
- Consumption-based billing
- Scale-to-zero capability
- Maximum one replica
- No dedicated compute workload profile
- Temporary infrastructure removed after testing

This configuration minimized the duration of resource consumption.

The exercise may still incur usage-based charges beyond applicable free grants.

## 9. Limitations and Future Improvements

This was a controlled regional reconstruction simulation rather than an actual regional outage or production traffic failover.

Current limitations:

1. No real Canada Central outage was triggered.
2. No automatic DNS or traffic failover was configured.
3. The primary Terraform backend and recovery storage use LRS in Canada Central.
4. The recovery deployment depended on the availability of the external container registry.
5. North Central US may not satisfy Canadian-only data residency requirements.

Recommended future improvements:

- Evaluate geo-redundant storage for independent recovery artifacts.
- Protect Terraform state against a primary-region outage.
- Establish formal production RTO and RPO targets.
- Implement automated regional failover where justified.
- Monitor DR readiness through recurring recovery exercises.

## 10. Conclusion

**The regional disaster recovery drill completed successfully, with all reported verification tests passing.**

Northstar Cloud Services demonstrated that its containerized application could be reconstructed in North Central US using Terraform and a versioned container image.

The exercise also demonstrated practical cloud engineering troubleshooting, including investigating Azure Policy restrictions, checking regional quotas, validating deployments, measuring recovery duration and removing temporary infrastructure to control costs.

The existing production application in Canada Central remained operational throughout the test.

**Final Status: PASS — Task 9 Completed**
