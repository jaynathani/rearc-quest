## #1 QUEST-1: Added Dockerfile and docker-compose

Merged 2026-12-24

Modifications:
- Added Dockerfile
- Added docker-compose.yaml

Tested the app deployment locally, and it works fine

## #2 QUEST-2: terraform bootstraped

Merged 2026-12-24

Modifications:
- Added S3 bucket for terraform state and related resources (bucket, server side encrytion config, bucket versioning, public access block)
- Added ECR repository
- Added budget alerts

The bootstrap stack keeps local state, for security, because it creates the bucket that stores remote state. All other stacks will use S3 backend for remote state with locking.

## #3 QUEST-3: Added script to push image to ECR

Merged 2026-12-24

Modifications:
- Added shell script to push image to ECR with all the required checks

## #4 QUEST-4: Updated repository name

Merged 2026-12-24

Modifications:
- Updated repository name from "name" to "quest"

## #5 QUEST-5: Change base image to alpine

Merged 2026-12-24

Modification:
- Changed base image to Alpine as critical vulnerabilities in the 26-slim image were found.

## #6 QUEST-6: vpc and networking

Merged 2026-12-24

Modification:
- Added VPC, subnets, internet gateway, VPC endpoints, route tables

## #7 QUEST-7: Added fargate-ecs specific resources

Merged 2026-12-25

Modifications:
- Created Cloudwatch log group
- Created the ECS cluster
- Created ECS task definition
- Created IAM role for the task execution and the policy attachment document
- Created Security Group for the tasks
- Created VPC security groups egress rules for tasks to endpoints and tasks to s3

## #8 QUEST-8: added alb related resources

Merged 2026-12-25

Modifications:
- Created aws load balancer and related resources
- Created ecs service

## #9 QUEST-9: Added self signed TLS certificate and updated listeners

Merged 2026-12-25

Modification:
- Added script to create a Self Signed certificate and uploaded it to ACM
- Updated load balancer listeners

## #10 QUEST-10: Update readme

Merged 2026-12-26

Modifications:
- Updated README on the root dir
- Added README for the bootstrap and the env Terraform scripts

## #11 QUEST-11: aws deployment screenshots

Merged 2026-12-26

Modification:
- Added screenshots for the 5 tests
- Updated links in root README 

## #12 QUEST-12: GCP Bootstrap Config

Merged 2026-12-26

Modification:
- Added bootstrap terraform config for GCP

## #13 QUEST-13: Script to copy container image from AWS to GCP

Merged 2026-12-26

Modifications:
- Added a shell script that would copy to container image from AWS to GCP.
- The image is already built and has been validated working. Did not make sense to build it again unless there were any changes to the underlying code between the AWS and GCP deployments

## #14 QUEST-14: Added kubernetes config files

Merged 2026-12-26

Modifications:
- Added helm chart and kubernetes config files

## #15 QUEST-15 GCP Terraform Config

Merged 2026-12-26

Modification:
- Added GCP base config

## #16 QUEST-16: Added ingress and tls config

Merged 2026-12-26

Modification:
- Created TLS certificate script
- Added ingress for GKE
- Redeployed the app on GCP

## #17 QUEST-17 Added GCP screenshots

Merged 2026-12-26

Modification:
- Added GCP screenshots for all the statuses

## #18 QUEST-18 Update Docs

Merged 2026-12-27

Modification:
- Updated root Docs with GCP information
- Added Terraform docs for GCP Bootstrap and Env config
- Added example.tfvars

## #19 QUEST-19: Updated links to screenshots

Merged 2026-12-27

Modification:
- Updated Links to screenshots
