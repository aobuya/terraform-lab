# terraform-lab

A minimal Infrastructure-as-Code pipeline: Terraform defines Azure resources and an Azure Pipelines definition runs `init`, `validate` and `plan` on every push to `main`.

```mermaid
flowchart LR
  A[git push main] --> B[Azure Pipelines]
  B --> C[terraform init]
  C --> D[terraform validate]
  D --> E[terraform plan]
```

## What this demonstrates
- Pinned Terraform (`1.5.7` in CI, `>= 1.5.0` in code) and a pinned provider (`azurerm ~> 3.0`).
- A reviewable plan step before any apply.
- A `.gitignore` that keeps state and local files out of Git.

## Layout
```
azure-pipelines.yml     # CI definition
terraform/              # provider config, variables, resource group
```

## Run locally
```bash
az login
cd terraform
terraform init && terraform validate && terraform plan
```

See [TODO.md](TODO.md). Licensed under MIT.
