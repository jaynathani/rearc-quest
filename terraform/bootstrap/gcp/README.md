# GCP bootstrap

Creates what the main GCP stack needs before it can run. Apply it once per project.

| File | Creates |
|---|---|
| `apis.tf` | Turns on the Google Cloud APIs the project uses |
| `state.tf` | Storage bucket for Terraform state: versioned, not public |
| `registry.tf` | Image registry with tags that can't be overwritten |
| `budget.tf` | Monthly budget with alerts at $10, $25 and $50, counted before credits |

## Inputs

| Name | Required | Default | Purpose |
|---|---|---|---|
| `project_id` | Yes | | Project for all resources |
| `billing_account_id` | Yes | | Billing account the budget watches |
| `region` | No | `us-east1` | GCP region |

## Outputs

| Name | Used by |
|---|---|
| `tfstate_bucket` | `terraform init` in `envs/gcp` |
| `registry_url` | `scripts/copy-image-to-gcp.sh` and Helm |

## Good to know

- **State is local**, because this stack creates the state bucket. Keep `terraform.tfstate` safe, because git ignores it.
- **New APIs take a few minutes to start working.** If an apply says an API is disabled, wait and run it again.
- **Budget alerts go to the billing account's administrators.**
- **Destroying this stack leaves the APIs on**, so other things in the project keep working.
