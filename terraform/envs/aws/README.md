# AWS environment

Runs the quest app on ECS Fargate behind a load balancer. Apply `bootstrap/aws` first, then push an image and create a certificate.

| File | Creates |
|---|---|
| `network.tf` | VPC with public and private subnets in two zones |
| `endpoints.tf` | Private access to ECR, S3 and CloudWatch Logs |
| `alb.tf` | Load balancer, HTTPS listener, HTTP redirect |
| `ecs.tf` | Cluster, task definition, service, logs, execution role |

## Inputs

| Name | Required | Default | Purpose |
|---|---|---|---|
| `aws_account_id` | Yes | | The only account this stack may be applied to |
| `certificate_arn` | Yes | | From `scripts/create-cert.sh` |
| `secret_word` | No | empty | The word shown on the index page |
| `image_tag` | No | `1.0.1` | Released image version to run |
| `ecr_repository_name` | No | `quest` | Registry created by the bootstrap stack |
| `region` | No | `us-east-2` | AWS region |

## Outputs

| Name | Purpose |
|---|---|
| `app_url` | HTTPS address of the app |

## Common changes

- **Release a new image:** push it, update `image_tag`, then plan and apply.
- **Update the secret word:** change `secret_word`, then plan and apply.

Both create a new task definition revision, so the plan shows it as replaced. ECS starts the new tasks before stopping the old ones.

## Good to know

- **State is in S3** with locking. The bucket name is passed to `terraform init`, because it contains the account ID.
- **There is no task role on purpose.** The app needs no AWS permissions. The execution role is only for pulling the image and writing logs.
- **Private subnets have no internet route.** If a task needs another AWS service, add a VPC endpoint for it.