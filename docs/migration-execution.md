
# Northstar Cloud Services — Migration Execution

## Objective
Migrate the Northstar Operations Portal from local
Docker/Kubernetes to Microsoft Azure.

## Source Environment
- Docker and local Kubernetes
- Nginx web application
- Image hosted in GitHub Container Registry

## Azure Target
- Service: Azure Container Apps Express
- Region: Canada Central
- Deployment: Terraform
- Container: 0.25 vCPU, 0.5 GiB RAM
- Scaling: 0–1 replicas
- HTTPS ingress: Enabled

## Challenges and Resolution
1. Azure App Service F1 deployment blocked by
   a subscription quota of zero.
2. Selected Azure Container Apps after checking
   regional quotas and consumption pricing.
3. Corrected an unsupported Azure Monitor log
   destination in the Express environment.

## Verification Results
- Deployment: [PASS]
- Azure provisioning: [PASS]
- Application HTTPS URL: [https://ca-northstar-web.icywave-53e5d41b.canadacentral.azurecontainerapps.io]
- HTTP response: [200]
- Terraform state: [PASS]
- Terraform drift check: [PASS]
- GitHub Actions CI: [PASS]

## Rollback
Restore the previously tested container image
in Terraform and redeploy after reviewing the plan.

Known-good image:
ghcr.io/vrisagp/northstar-web:sha-e54655d3031f8da95d038c050e23a29dabac13af

## Cost Controls
- Consumption-based hosting
- Minimum replicas: 0
- Maximum replicas: 1
- No dedicated compute plan
- Monitor actual spending in Azure Cost Management

## Outcome
Status: [SUCCESS]
Completed: [2026/12/05]
```
