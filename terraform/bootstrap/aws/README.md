# AWS bootstrap

Creates what the main stack needs before it can run. Should be applied once per AWS account.

| File | Creates |
|---|---|
| `state.tf` | S3 bucket for Terraform state: versioned, encrypted, not public |
| `ecr.tf` | Image registry: scans on push, tags can't be overwritten |
| `budget.tf` | Monthly budget with email alerts, counted before credits |

## Inputs

| Name | Required | Default | Purpose |
|---|---|---|---|
| `aws_account_id` | Yes | | The only account this stack may be applied to |
| `budget_alert_email` | Yes | | Receives the budget alerts |
| `budget_thresholds_usd` | No | `[10, 25, 50]` | Spend levels that trigger an alert |
| `region` | No | `us-east-2` | AWS region |

## Outputs

| Name | Used by |
|---|---|
| `tfstate_bucket_id` | `terraform init` in `envs/aws` |
| `ecr_repository_url` | `scripts/push-image.sh` |

## Usage

```bash
cp example.tfvars terraform.tfvars    # fill in your values
terraform init
terraform plan -out bootstrap.tfplan
terraform apply bootstrap.tfplan
```

## Good to know

- **State is local.** This stack creates the state bucket, so it can't store its own state there on the first run. Keep `terraform.tfstate` safe, because git ignores it.
- **The bucket is protected.** To delete it, set `prevent_destroy` to `false` and empty the bucket first, including old versions.
- **Renaming the registry is a disruptive modification which deletes it**, along with every image inside.