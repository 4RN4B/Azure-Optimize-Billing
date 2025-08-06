# Azure Billing Cost Optimization (Hot/Cold Data Tiering)

This Terraform-based project implements a cost-optimized serverless architecture for managing billing records in Microsoft Azure. It uses a hot/cold data tiering strategy with:

-   **Hot Tier**: Azure Cosmos DB (stores recent billing records <= 3 months)
-   **Cold Tier**: Azure Blob Storage (archives older billing records)
-   **Automation**: Azure Function (archives and deletes old records from Cosmos DB)

---

## 📁 Project Structure

```
azure-billing-cost-optimization/
├── main.tf                  # Root Terraform file to call modules
├── terraform.tfvars         # Input variables for deployment
├── modules/
│   ├── cosmosdb/            # Cosmos DB setup with TTL
│   ├── storage/             # Blob Storage for archival
│   └── function_app/        # Serverless archival function infrastructure
```

---

## ⚙️ Modules Overview

### ✅ Cosmos DB Module

-   Serverless Cosmos DB with TTL set to 90 days
-   Data older than 3 months is automatically marked for deletion

### ✅ Blob Storage Module

-   Configured in `Cool` tier for low-cost storage
-   Stores billing records as JSON blobs

### ✅ Function App Module

-   Timer-triggered Azure Function runs periodically
-   Archives old records from Cosmos DB to Blob Storage
-   Deletes from Cosmos DB only after successful archival

---

## 🚀 Deployment

1. Initialize and apply Terraform:

    ```bash
    terraform init
    terraform plan
    terraform apply
    ```

2. Deploy Azure Function code:
    ```bash
    cd archive-function
    ./deploy_function.sh
    ```

---

## 🧠 Key Benefits

-   ✅ No changes to existing APIs
-   ✅ Zero downtime
-   ✅ No data loss
-   ✅ Fully automated archival
-   ✅ Cost-efficient

---

## 📌 Requirements

-   Terraform v1.4+
-   Azure CLI logged in
-   Python 3.x (for Function)

## Reference

> Please refer to: [Chatgpt Reference](https://chatgpt.com/share/68939f28-43c8-8001-aeaa-3111cd68aff3)
