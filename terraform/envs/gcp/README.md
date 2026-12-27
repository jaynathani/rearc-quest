# GCP environment

Creates the network and a GKE Autopilot cluster. Apply `bootstrap/gcp` first. The app is deployed separately with the [Helm chart](../../../deploy/helm/quest).

| File | Creates |
|---|---|
| `network.tf` | VPC, subnet with pod and service ranges, fixed public IP |
| `gke.tf` | Autopilot cluster and the nodes' service account |

## Inputs

| Name | Required | Default | Purpose |
|---|---|---|---|
| `project_id` | Yes | | Project for all resources |
| `region` | No | `us-east1` | GCP region |

## Outputs

| Name | Purpose |
|---|---|
| `ingress_ip` | Public address of the load balancer |
| `cluster_name` | Name of the GKE cluster |

## Good to know

- **The load balancer isn't in Terraform.** GKE creates it from the chart's Ingress. Uninstall the Helm release before destroying this stack, or the load balancer is left behind.
- **Nodes are private and there is no NAT.** They reach Artifact Registry through Private Google Access.
- **The control plane has a public address**, protected by Google sign-in. Limit it to known networks for production use.
- **Autopilot adds nodes when pods need them**, so an empty cluster may show none.
- **`deletion_protection` is off**, because this cluster is short-lived.
