# Private Corporate RAG & Query Analytics Infrastructure (Azure + Terraform)

Declarative **Terraform (IaC)** blueprint for an internal-only corporate RAG assistant designed to index large operational manuals, restrict access strictly to the corporate network, and capture structured query logs to identify recurring employee friction points.

## Architecture Highlights
- **Network Isolation (Zero Public Access):** Virtual Network (`10.0.0.0/16`) with a delegated subnet (`10.0.0.0/23`) and an internal-only Azure Container Apps Environment (`internal_load_balancer_enabled = true`, private static IP, `.internal.` FQDN).
- **Vector & Hybrid Search:** Azure AI Search (`free` tier) paired with private Azure Blob Storage (`manuals` container) for document ingestion and retrieval.
- **Query Analytics & Operational Insights:** Dedicated `query-logs` Blob container and Log Analytics Workspace to store structured user queries, detected topics, and confidence scores for recurring-issue reporting.
- **Zero-Secrets Security:** User-Assigned Managed Identity with least-privilege RBAC (`AcrPull`, `Storage Blob Data Contributor`, `Key Vault Secrets User`, `Search Index Data Contributor`) and Key Vault for LLM API keys.
- **Dynamic HCL Patterns:** Uses `locals`, `for_each` container provisioning, and `lifecycle { ignore_changes }` to decouple infrastructure from app image deployments.

## Repository Structure
```text
.
├── infra/
│   ├── main.tf         # VNet, Subnet, AI Search, Storage (for_each), Key Vault, RBAC, Internal ACA
│   ├── providers.tf    # Terraform & AzureRM v4 provider config
│   ├── variables.tf    # Configurable project, region, and storage containers
│   └── outputs.tf      # Private FQDN, internal static IP, AI Search endpoint
└── .github/workflows/
    └── ci.yml          # Automated terraform fmt & validate on push/PR
```

## Quick Start

```bash
git clone [https://github.com/MrDjiego/azure-rag-infra-terraform.git](https://github.com/MrDjiego/azure-rag-infra-terraform.git)
cd azure-rag-infra-terraform/infra

az login
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)

terraform init
terraform plan
terraform apply
```

### Tear Down ($0 Cost)
```bash
terraform destroy
```
