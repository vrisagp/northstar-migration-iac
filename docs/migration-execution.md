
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

Commit the report with a message such as `Document Northstar Azure migration and verification results`.

## Step 6 — Cost review and cleanup plan

Azure Container Apps Express uses consumption-based pricing and supports scaling to zero, but usage beyond the free grant can incur charges. <Cite ref="turn315696search17"/>

In Azure Portal, open **Cost Management + Billing → Cost analysis**, select the Azure for Students subscription, and filter to resource group `rg-northstar-migration-cac-001`. Check charges again after usage data becomes available.

For now, keep the Container App deployed for our next disaster recovery tasks. When the lab is finished, we'll remove the Container App and its environment through Terraform while preserving the resource group and remote-state backend as appropriate.

## Task 6 completion checklist

{@body const checks=["Terraform state contains all three resources","Container App provisioning succeeded","Northstar portal loads through HTTPS","HTTP 200 returned","Terraform plan reports no changes","GitHub Actions CI is green","Migration report committed to GitHub"]}
{@body const [done,setDone]=DIL.useState([])}
<box border radius="lg" padding={3} gap={3}>
  <row align="center" justify="between">
    **Verification progress**
    <text color="secondary" tabularNums>{done.length} of {checks.length}</text>
  </row>
  {#each checks as c,i}
    <checkbox key={i} checked={done.includes(i)} onChange={v=>setDone(p=>v?[...p,i]:p.filter(x=>x!==i))}>{c}</checkbox>
  {/each}
  <button block disabled={done.length!==checks.length} onClick={()=>GenUI.issueNewTurn("I verified all seven Task 6 completion checks. Mark Task 6 complete and provide the full end-to-end Task 7 implementation for Northstar Cloud Services, including backup, restore verification, cost controls, and one interview question.")}>Confirm Task 6 completed and continue to Task 7</button>
</box>

### Interview question

**Q: How did you verify a successful cloud migration?**

**Answer:** "I verified that Azure had provisioned the infrastructure, tested HTTPS accessibility and the application's HTTP response, confirmed that Terraform tracked all resources without configuration drift, and reviewed GitHub Actions validation. I documented the deployment, troubleshooting, rollback procedure, and cost controls."

Once these checks are confirmed, **Task 6 is complete**, and Task 7 will focus on **backup and recovery protection for Northstar**.
